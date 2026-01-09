import 'package:blinkitui/pages/cartpage.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import '../cart_provider.dart';

class Productpage extends StatefulWidget {
  const Productpage({super.key});

  @override
  State<Productpage> createState() => _ProductpageState();
}

class _ProductpageState extends State<Productpage> {
  bool showPopup = false;

  void showAddPopup() {
    setState(() => showPopup = true);
    Future.delayed(Duration(seconds: 5), () {
      if (mounted) setState(() => showPopup = false);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Scaffold(
          appBar: AppBar(automaticallyImplyLeading: true),
          backgroundColor: const Color.fromARGB(255, 198, 198, 203),
          body: Column(
            children: [
              SizedBox(
                height: 300,

                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        spacing: 284,
                        children: [
                          InkWell(
                            borderRadius: BorderRadius.all(Radius.circular(30)),
                            onTap: () {},
                            child: Padding(
                              padding: const EdgeInsets.all(10.0),
                              child: Container(
                                height: 40,
                                width: 40,
                                decoration: BoxDecoration(
                                  // ignore: deprecated_member_use
                                  color: Colors.white.withOpacity(0.8),
                                  shape: BoxShape.circle,
                                ),
                                child: Center(
                                  child: Icon(size: 35, Icons.arrow_drop_down),
                                ),
                              ),
                            ),
                          ),
                          // Row(
                          //   spacing: 10,
                          //   children: [
                          //     InkWell(
                          //       borderRadius: BorderRadius.all(
                          //         Radius.circular(30),
                          //       ),
                          //       onTap: () {},
                          //       child: Container(
                          //         height: 40,
                          //         width: 40,
                          //         decoration: BoxDecoration(
                          //           color: Colors.white.withOpacity(0.8),
                          //           shape: BoxShape.circle,
                          //         ),
                          //         child: Center(
                          //           child: Icon(
                          //             size: 30,
                          //             Icons.favorite_border,
                          //           ),
                          //         ),
                          //       ),
                          //     ),
                          //     InkWell(
                          //       borderRadius: BorderRadius.all(
                          //         Radius.circular(30),
                          //       ),
                          //       onTap: () {},
                          //       child: Container(
                          //         height: 40,
                          //         width: 40,
                          //         decoration: BoxDecoration(
                          //           color: Colors.white.withOpacity(0.8),
                          //           shape: BoxShape.circle,
                          //         ),
                          //         child: Center(
                          //           child: Icon(size: 30, Icons.search),
                          //         ),
                          //       ),
                          //     ),
                          //     InkWell(
                          //       borderRadius: BorderRadius.all(
                          //         Radius.circular(30),
                          //       ),
                          //       onTap: () {},
                          //       child: Container(
                          //         height: 40,
                          //         width: 40,
                          //         decoration: BoxDecoration(
                          //           color: Colors.white.withOpacity(0.8),
                          //           shape: BoxShape.circle,
                          //         ),
                          //         child: Center(
                          //           child: Icon(size: 30, Icons.ios_share),
                          //         ),
                          //       ),
                          //     ),
                          //   ],
                          // ),
                        ],
                      ),
                      Container(
                        height: 200,
                        width: 400,
                        decoration: BoxDecoration(
                          image: DecorationImage(
                            image: NetworkImage(
                              'data:image/jpeg;base64,/9j/4AAQSkZJRgABAQAAAQABAAD/2wCEAAkGBxITEBETEhIVFRUWFRUVGBYVGBUVFxUXGRYWFhUVFRUYHSggGBomHRUVITEhJSkrLi4uGB81ODMsNygtLisBCgoKDgwNGgsPGjUlFSU3Ny83Ky03ODc3NDc3LisuKzU3Kzg3KysyNDc1Ky41LSw3Ny4tKzU3Ky0tKzIrLTgwK//AABEIAOEA4QMBIgACEQEDEQH/xAAcAAEAAQUBAQAAAAAAAAAAAAAABQMEBgcIAgH/xABJEAABAwIDBAcDCQYDBgcAAAABAAIDBBEFEiEGMUFRBxMiYXGBkTKhsRRCUmJygpLB8AgjU6LR4XOywhUkM0Oz0iVjZHSDk8P/xAAVAQEBAAAAAAAAAAAAAAAAAAAAAv/EABsRAQACAgMAAAAAAAAAAAAAAAABAhFBMTKB/9oADAMBAAIRAxEAPwDeKIiAiIgIiICKA2j2yoaLSonaH2uIm3fIb7jkbcgd5sO9YHXdOMQv1FFI/vlkZF7mB6DbaLR83TbVH2KSFn2nPk+GRWknSxiD9z4WfZj/AO8uQb7Rc8y7c4k/fVv+6I2f5GhWUuNVb/bqp3eMshHpmsg6Rkka0XcQBzJAVr/tWnvbr4r8s7L+l1zcWlxudTzOp9SvQi7kHTLHgi4II5jVelzXRzyRHNFI+M843OYfPKdVmmA9JdTEQ2paJ2fSADZR6Wa7wNvFBuBFHYJjcFVHngkDhxG5zDyc06g/HgpFAREQEREBERAREQEREBERAREQEReJpWta5znBrWguc4kANAFySTuACD2tPdJfSe5r30lA+2UlstQNSCNDHCeY1Bfw3DXUWe3XSy+XrIKAZIyCwzm4e8HQmIf8sfWPa10DbArU0htoEHqWXUkklxJJJJJJO8uJ3nvK8daeS8Bi9hqD2157lUa9UgvpQSNNUkd4UpC4EaLO9keilk2G9ZUOdHUTWkiIv+5ZbsNfGdHZr3cDYi4AsRc69xPD56OofTzNyyNI0GrXg+y9h+c02Nj3EGxBACQaFUDVQhcSLkWVdqD1lXhzVUC9dS48D6IPFDWywSCWF5jeNzm/AjcR3HRbV2S6RYp8sVVlhl3B+6KQ+J9h3cdOR1stWGjceHqQvDqA8SAg6Lhqo3khj2uI3hrgbeirLmvDmdVMHxS2eNQI/aa76Qy3I7+azyPbjFHAZYAbaXMEjM3eS9wHpog2wi1tQ9I08ZtWU1m8XRbx3lmZ1/ULPsLxKKoibLBI17Hbi3nxBG8Ecigu0REBERAREQEREBERBRq6qOJjpJXtYxou57yGtaOZcdAtMdMG3UdQyOko5g+M9uZ7Do6x7EV+IuMx+73qe6fa3LRU8QP/ABJw4jm2Njj/AJnRnyWhXQuuSzW+8fGyC4JVINX0P0AIN+VivgD+DD56IPQavuVBDIfohehSO4v9Ag+Bqm9i6CGbEKWKoe1kRkBdnIAfbVsWunbcGt+8eNlDijbxc4+dlXpMPEssULRrNJHDe5JHWPay/wDMg64Wiv2gJZG11I63YZAS02+c6R2cX7g1nr3rejRYALH9tdlYsQpzE/svbcxv3ljjz5tNhcdw4gINA4fiDZGi3t7rc1JthDRdx3am+4KN2Zw0RTTtJBMbnMuDdpOYtJaeI7Jse9fNvK4xRRtYbF7r+TbH4kIMgo4nvF2hjG/SlJaSObWNBP4squBTtbfrKof/ABxhtvN7n39FqV+PVJFutd5WCs5Kl7vae53iSUG3Z8Rw9mj5XvP1pS2/lFlVq/a2gaexAxxHHq8x8nOB+K1bGrqJBsZ/SE61o47DlcNHoFaS7YVL+IHqViMIKvYWoJd2ISP9p5KynYnaJ9LMHi5YbCVg+e36QH02jUc7W46YbC1SGHyWcEHS8Ugc0OaQWuAII1BBFwQeS9rE+jevz0piJ1hdlH+G7tR+Q7TB9hZYgIiICIiAiIgIiINT9O+B1ErKepjaXxQNlEgb7UYcYz1luLexqRutfdcjTVMNV030iSZcJxE86WZv4mFv5rmOJxBFuNviQguJHar4F5LTzVQR+P68EHxfLqoIxyXoBBRWx+i/YSofUUtdJkbA0ukaCbvkNnNZ2QLNAd2rk/NGmtxr4hdK7DRZcMoR/wCmhPm5gcfignFE7W4gaegq5m+0yGRzft5Tk99lLLG+kdhOFVoH8InyBBPuBQc97M1GRh8G+64VHbEdayI/Rzj1yEf5SrPC5LXHIkfmPiryrGaNw5WP5fAn0QYWBqqgYEqmWeQvQKCrGArqnBJDWgk8gLn0CtGFZbsni00VNXMhcGyNY2dpIDtGkNm0Onslp8kFvhuCVMovHA9wuRewaLg2Iu62oIIsqUJWaQF8jndRKIwZaevbme5jHRytPWsdbeM7HGxG8rG8fpRFVzNHsl2dvItf2227u1byQeIirqI2KsoirppQbR6Mq7LUtbfSaMs8Xs7bP5etW01oTZiv6tzJP4T2yab8rTd4Hi3MPNb6BQfUREBERAREQEREGMdJp/8ACK//AAT8QuaIh2m+XxK6a6SW3wjEO6nkPoL/AJLmaH2m/riUFe25VQF45KoEH0BfbL6F9QeCF05suLUNH/7eH/ptXMtl0tsfJmw6hPOmg/6bUEurTFqITU80J3SRvjP3mlv5q7RBx/ECyZzXAg8RyLTYjx19ylo7HQ7jofA6FXvSjhnybFqiws10nWt7xKMzvIOc8eSjoToEGM4vEQ7XwKtYzopzaKHeeYDv+73hygYzqgrNU5spVCOrhLvYeTE/vZICw37u0D5KCCrMQZxiWFRMjooZqqImN0sbnMIe5sbrvYSzfoRl7s4VDaCpp3/JxTyGTq4hE5zmltww9jQgcCR5BfcNqKSZjoIaQRzdS6Rr3Ozl0sYEhY0OucrsruO7SykXV09ZSVGeAMYxrJ4iyN7GdknPZxNnHI42tyKCAiKu2HRWMRV5EUE1gU1n25remx9X1lFCSbljerN994yWXPiAD5rn2jfZwPetx9Glbfr4ueWUd5tkf6ZY/wASDOUREBERAREQEREEJtxCX4ZiDRvNJUAePVOt71y5CdWfrif6rrevgzxSM+kxzfVpH5rkOnd2WE7/AOzUF/yVUKm781UCD0F6C+BfUHziuh+jeoz4VRnkws/+t7o/9K544rePQ1VZsOLP4U0jfxZZP/0KDO0REGmf2gsJuaWoA3tdC4+HbjHvl9Fq+glu0eH9j710P0r4Z1+FVGnaitOO7Jq/+QvHmuccONi5vI+46/G6C5xSPNGDyJb6i4+DvVYkRY+BWbObdj282k+be1+RHmsQr2Wee9B5CqsKosOiqsKDKdiq6ojmPURGQOMfWWYX5WBx3EaMJBdqfyWUy4dUvidTwTdWKeaWJ4LyxpiflkhJLRcgMflste4diEsObqpHR5gA4tNiQNRqqjpnPN3uc883kuJ4ak6oJB8eR7mEg5XFtwbg2Nrg8RormIqPiKvYigvWHVbA2AxDJUU7idHEwu8JLBo/GI1r1pU9gMx1DTZ29p5OGrT5EAoOhUVvh9UJYYpW7nsa8eDgD+auEBERAREQEREBclY3T9XU1UdrdXUzMHg2R7R/lC61XNHSjSGPF64cHOZKPBzI3OPrnQQQNx4gKo0qhTnsju0/XqqwCCpdfQ5eWhe7oC2b0IYhaappyfbY2Vo72HK/zIez8K1mpXZXGPklZBUWJaxxzgbyxwLXgDibG4HMBB0qijNn8egrIutgcSL2IIs5ptezh4EdxUmgp1ELXsexwu1zS0jmCLEehXJWIUjqerkidvY98Z73McRf3FdcrnXpswzqcTfIBpK1kw5X9h49WE/eQY/C+xB5EH81juPU+V5HIkeI4H4Kdp3aKzx+G7Q7m23m3T4ZfVBjcRVVqoMOqrBBcRlSuG07XOZmJsXtabWBGY2BuQbbwdx0uohhUxh+H52Z3SNY3MGk7yO0xpJBIFh1jTv3X3JiZ4VW1a9ozr3STxugbDI0MvlLeJ1zA2cbHUcN433VCIqRocFivkOYOdFnaS5mW98p9gEGxykWcQc3dcxUJRKQiKkcJlyyBRcRV1C6xCDe/R9V56Us4xSOb911pG+Qz5furJ1rbo1r7TlnCWL+aM3AHeWvefurZKAiIgIiICIiAtFdPNDlr6ab+NTmPzjebn0mb6Leq1d0/wAY+RUsnzhUZAe50Mjne+NqDStK7Ujz/XqroL3E5pgBNg4G3fb9XVmatoQXMjbtIuR3jhzV5HgcY1dIS4ag67/NRHy65sBv09VKiKU/OaPeUFMleHTNHFW3Uk7yVb1MNiO/TzQbl6DXuc6pt7IjiB7zmk6v0aHeq20sA6F6Dq8PdJ/FlcR9lgEYH4mv9Vn6AtWdPeF56WnnA1je6M/ZkFwT96MD7y2moHbvDPlOHVcQF3GMuaPrstIwerQPNBzLhknZA5aemiuq5maI/VIPkeyffkUdROyvcPP10P5KYibmu36QLfMjs++x8kGDzts4jvXtpVXE2WdfmrdjtEFwwq8hmcGloOhNyOe7+g9Ao5sqrskKCVdUPebve555uJce/UqvE8KMjcruIoJSKRXUblHQlXsRQZnsniHVyQyX/wCHI0nuaexIfwOet6LnLB3XJadzgR6iy37s9VGWkp5DvdEwnxyjN77oJBERAREQEREBaq/aCk/3SjbzqSfSGQf6ltVah/aEk7GHt5vmd+FrB/rQakc27Gt81SZCLKoJBny8m/0/uqgGp70EYWEO0B8eXJZC7EGc7nkPgo2enJHZNtb9x37xz1PqV8p6Eggude3AIL8rxK0EAngQfRe18I3hB0tsjQdRQUsRFi2JmYfXIzP/AJi5S6htjsX+VUNPNe7nMAf/AIjezJ/MCfAhTKAiIg5T2vw35LiM8VrBkr2j7Djmj/lLF9idoCs36fcFLKiKqaNJWZXH/wAyPcT3lpH4CsCopLtB8D66oIvaOHtuI4nMPBwzW8r28lArLsbhzRtdy7J8Dct9+YeYWJOGqD61XEXcrYK4heRuNvBBfRxHu3X37939Vdx258uXLVR0ZV3CgkInK9hKs4IXHgr2OO28+Q1PoglsJPavyW99iAf9nUl/4TT66j4rQmC0z6ieOni1dI4N56fOJtuaBcnjYFdI0dO2ONkbfZY1rB4NAA+CCsiIgIiICIiAtPftAQkvww/N/wB5bfvd1BHuafRbhWKdJWzJr6B0cduujcJob6Xe0EFl+GZpc3XQEg8EHM7xlmJPMg+F7H4q9Ko4oy7iSCyRpyyRuBa5rtzgWnUbl7hddo9D+vRBcBU5akN4E/BfWFfJI83HTkgqU8wcLqoVRghDb24qsg2j0JY1Z89I4+1++j8RZsg9Mht3OW3Fy7g2JPpqiGdntRPDgN2YbnNvyc0ub5rprD61k0Uc0ZuyRrXtPcRcXHA9yC4REQQe2ezza+jlp3WDj2o3H5kg9l3hqQe5xXMkUL6eaSCZpY+Nxa5p3jXXx33vuIII0K63WC9JewkFbE6oDhDURMLhLa4c1oJLJR85tr2O8X4jQhpYwZgWkXBFj+ufHxWHYvhkkL+0LtPsvA0d/Q8x+VisowjFmjsSaW0vvt3Hu71kRLXMPsuaR3OaR3jcUGsKagkfq1ptz3BSdNgTj7Th4NFyskqS1uga0AfVaAPK1go+WtB0zE9wuR7tEFOLC42b9ftH8hr7lX61jdGj0Fvef6K3L3u9llu939B/VBRPPtOPgNPgg+VGIEcWt8dfcdPcprYjZSbFZZGMmbGyNrHPe8OcBnLg0NjFgT2HcRuUUMIDgWMY57nAgBrS5xNtLNAJJW/einZl9FSPMjMkkzg4t4tY0WY13f7Rtwzc7oJHY3Yqmw5h6q75HCz5X2zEb8oA0a3uHIXJsslREBERAREQEREBERBH1+B0s7g6amglcNzpI43kcrFwJC5y24wT5FiVRABaNx62Ll1byS0DuBD2fcXTq1t037OGejbVRj95S3c628wm3WfhIa/uAdzQaRB18VUuqLXXF+fxXtrkGWno3xbqXS/J2NygnqzI10rgPohl2k92a/msVgmDhcKUG01b1TYRVziNuga2RzbDg3MDct7ibKMCD0StrdC+01s1BI76UkF/xSRj3vHi/ktT3XumqHxvZJG4texwc1w3tcDcFB1eix7YjadlfStlFmyNs2Vn0H23j6p3g+W8FZCgLHekOpMeF1rh/CLPJ5DD7nLIlb4jRRzwyQytzMkY5jhuu1wsdRuPeg5JwOlEkjy4XGpUhWYdYjI4t4mxI8N3mr7ajAzhNdJTtkEzCxsjXHsuDXOcA1/C4ybxv00G4UYpS8ZiLE8O5BaNw4b3EuPeb/FXTIGjcF7XwlAXy6+Fy+NuSA0EkkAAakk6AAcyUGz+hbCM0k9W4aMHUs+0bOkPkMgv9Zy2yojZLBxSUcEGmZrbvI4yO7Tz4ZibdwCl0BERAREQEREBERAREQF5kYHAtcAQQQQdQQdCCOS9Ig5f222cOHV0kGvVO7cLjfWMnQX4lp7J8AeIUKSujukjZEYjRljbCeO74XHTtfOjJ+i4C3ccp1subrOBcx7S17CWua7QgtNnNI4EEEHwQVS7TRZScGwX5NmdiNU6oLdGiCwa6250ZaRa/KXwKxFrl7BQeor21Nyvd1UpaGolBMFLPKBvMcUjwPHI02VBrt4sQRvvzQTOyu0U1DUtni1HsyRk2bKzi08jxB4HmLg9HYDjUNXAyeB2Zjt4+cx3FjxwcP7i4IK5aUzsttNUUE3WQHQ2D43exK0cHciNbOGo7wSCHTqLHtk9sKavZeJ2WQC74X2D28yPpN+sNOdjoqXSHtKKCgllBHWu/dwjnI4GxtxDRdx7moNE9JGI/KcXq3NN2tkELfCICN3lnDz5q1boAOSjMPZqXHW3E6knmTxV46RBVL14L1RdKqTpUFd0iz3of2eNRVGpeP3VOdL7nTWu0fdBzeJYsHwDCpqypjp4Bd79ST7LGj2pH/VFx4kgbyF0zs9g0VJTRU8Q7LBa53vcdXPdb5xNz5oJFERAREQEREBERAREQEREBERAWqOmDYIy5q+kZeVo/fRt3yNA0kYBve0CxHzgOYsdrog4+a+4/XqF7a5bf6TujAvc+roGdo3dLTt+cd5khH0uJZx3jXR2mw7eDoRoQdLEaEEHce5BIR1sojMYlkEZ3xh7ww333Zex9FSzAbz5BUGvVVr0HtrxyP6716K8hy8uktvsB5lBUimcxwexxa5puHNJa5p5tcNQVXx/aOqrTF8olMnVNLGXDRYE3JOUC7jZoJ5NHiYuWW+nD4+K+x6aoLprsoAXh0qpRhz3BjAXOO5rQXOPg0alZbgnRlidTY9QIGG3aqD1Zt/hgF4PcWhBiTpVJbN7PVNdN1VNHmtbO86RxjnI/h4C5PAFbawLoVpmWdVzvnP0GfuYz3Egl58nBbKw7D4oI2xQRsijbuaxoaBzNhx70EJsPsfDh0GRnblfYyzEWdIRuAHzWC5s3hc7ySTkiIgIiICIiAiIgIiICIiAiIgIiICIiAsJ236NqWvvIP3FR/FYAQ/Sw61nz+GujtBrbRZsiDl7aTYPEKIkyQF8Y/5sIMjLc3WGZn3gB3lYy2S+4+i7HURiey1DUHNPSQSO+k6Nhd+K1/eg5QznmvdLA+V+SJj5Xn5kbXSPP3WgldOM6PcKBv8AIIPNuYeh0U9Q0EMLckMUcTfoxtaxvo0AIOfcC6JsSnsZGMp285nAutzEbLnycWrYGC9DVHHY1MklQ7iL9TH+Fhzer1stEFhhOC01M3LTwRxA7+rY1t+9xAu495V+iICIiAiIgIiICIiAiIgIiICIiAiIgIiICIiAiIgIiICIiAiIgIiICIiAiIgIiICIiAiIgIiIP//Z',
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    height: 30,
                    width: 200,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.only(
                        topRight: Radius.circular(10),
                        topLeft: Radius.circular(10),
                      ),
                    ),
                    child: Row(
                      spacing: 20,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(left: 8.0),
                          child: Row(
                            children: [
                              Icon(
                                CupertinoIcons.clock,
                                size: 15,
                                color: const Color.fromARGB(179, 20, 85, 23),
                              ),
                              Text(
                                "9 MINS",
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black,
                                  fontSize: 10,
                                ),
                              ),
                            ],
                          ),
                        ),

                        Row(
                          children: [
                            Icon(
                              Icons.star_outlined,
                              size: 15,
                              color: const Color.fromARGB(255, 255, 221, 0),
                            ),
                            Icon(
                              Icons.star_outlined,
                              size: 15,
                              color: const Color.fromARGB(255, 255, 221, 0),
                            ),
                            Icon(
                              Icons.star_outlined,
                              size: 15,
                              color: const Color.fromARGB(255, 255, 221, 0),
                            ),
                            Icon(
                              Icons.star_outlined,
                              size: 15,
                              color: const Color.fromARGB(255, 255, 221, 0),
                            ),
                            Icon(
                              Icons.star_half_outlined,
                              size: 15,
                              color: const Color.fromARGB(255, 255, 221, 0),
                            ),
                            Text(
                              "(4,032)",
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.black,
                                fontSize: 10,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  Container(
                    height: 250,
                    width: 480,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.only(
                        topRight: Radius.circular(10),
                        bottomLeft: Radius.circular(10),
                        bottomRight: Radius.circular(10),
                      ),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        spacing: 5,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          RichText(
                            text: TextSpan(
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 20,
                              ),
                              text:
                                  "Smart watch formal black custom model with touch panel",
                            ),
                          ),
                          Text(
                            "Only 3 left",
                            style: TextStyle(color: Colors.red, fontSize: 15),
                          ),
                          Text(
                            "1 pack",
                            style: TextStyle(color: Colors.black, fontSize: 15),
                          ),
                          Row(
                            spacing: 4,
                            children: [
                              Text(
                                "₹599",
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black,
                                  fontSize: 15,
                                ),
                              ),
                              Text(
                                "MRP",
                                style: TextStyle(
                                  color: const Color.fromARGB(
                                    255,
                                    155,
                                    153,
                                    153,
                                  ),
                                  fontSize: 15,
                                ),
                              ),
                              Text(
                                "₹699",
                                style: TextStyle(
                                  decoration: TextDecoration.lineThrough,

                                  color: const Color.fromARGB(
                                    255,
                                    155,
                                    153,
                                    153,
                                  ),
                                  fontSize: 15,
                                ),
                              ),
                              Container(
                                height: 15,
                                width: 50,
                                decoration: BoxDecoration(
                                  color: const Color.fromARGB(
                                    182,
                                    159,
                                    209,
                                    255,
                                  ),

                                  borderRadius: BorderRadius.all(
                                    Radius.circular(2),
                                  ),
                                ),
                                child: Center(
                                  child: Text(
                                    "40% OFF",
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: Colors.blue,
                                      fontSize: 10,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          Divider(),

                          InkWell(
                            onTap: () {},

                            child: SizedBox(
                              child: Row(
                                spacing: 5,
                                children: [
                                  Text(
                                    "View product details",
                                    style: TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.bold,
                                      color: const Color.fromARGB(
                                        179,
                                        14,
                                        61,
                                        17,
                                      ),
                                    ),
                                  ),

                                  Icon(
                                    Icons.arrow_drop_down,
                                    color: const Color.fromARGB(
                                      179,
                                      14,
                                      61,
                                      17,
                                    ),
                                    size: 20,
                                  ),

                                  Padding(
                                    padding: const EdgeInsets.only(left: 60.0),
                                    child: InkWell(
                                      onTap: () {
                                        context.read<CartProvider>().addToCart({
                                          "name": "Smart Watch",
                                          "price": 599,
                                          "mrp": 699,
                                          "image":
                                              'data:image/jpeg;base64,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',
                                        });
                                        showAddPopup();
                                        setState(() {});
                                      },
                                      child: Container(
                                        height: 50,
                                        width: 150,
                                        decoration: BoxDecoration(
                                          color: const Color.fromARGB(
                                            255,
                                            18,
                                            101,
                                            19,
                                          ),
                                          borderRadius: BorderRadius.all(
                                            Radius.circular(15),
                                          ),
                                        ),
                                        child: Center(
                                          child: Text(
                                            "Add to Cart",
                                            style: TextStyle(
                                              fontSize: 15,
                                              fontWeight: FontWeight.bold,
                                              color: Colors.white,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        if (showPopup)
          Positioned(
            bottom: 90,
            left: 0,
            right: 0,
            child: Center(
              child: GestureDetector(
                onTap: () {
                  Get.to(Cartpage());
                },
                child: AnimatedOpacity(
                  opacity: showPopup ? 1 : 0,
                  duration: Duration(milliseconds: 300),
                  child: Container(
                    padding: EdgeInsets.symmetric(vertical: 10, horizontal: 20),
                    decoration: BoxDecoration(
                      color: Colors.black87,
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: Text(
                      "✔ Added to Cart",
                      style: TextStyle(color: Colors.white, fontSize: 14),
                    ),
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}
