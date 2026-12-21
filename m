Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AA5E606A683
	for <linux-amlogic@archiver.kernel.org>; Mon, 21 Dec 2026 08:23:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=c9mxkjCu;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=qTpBUqdO;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=rnFT8u/V
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:Reply-To:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:References:Cc:To:Subject:
	From:MIME-Version:Date:Message-ID:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=OgmVXE2hKKJ+AxPntU+q22gF0k99DEWnhL7TUDj8Fg4=; b=c9mxkjCuKinVvwUVTgQM7Lxwny
	xVJqj+mmfAZzYiacIlTnA9WDvBXobHWbXnS2LSGSR3+RsHOUz6i3BkE0cWUHUJBCZg9Hpwofp8+3/
	Eg7waGs/tbaf6ouIOE1o6JA8TEW/8OV0Ll+ZI4l1dC+S4UqjDLudme0C+7LowhUFMs/lpw0+MO2RH
	o7IuC5gwt2TcN6x4Kus7Ig038O5aHNu2R8PMAkkL2WJ5J2RE8j/a2DMdgIUX8MMrghR39CNKmmvz7
	IglPbAai0DzZ35U/G35M+cTVYERJFlu9EqDML3PHw1Qo2kzJcEu0sdYLZojqYtTA+sHpfjZKG8uq6
	/dI/qdzw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfYg2-00000007SZ9-3Nol;
	Mon, 21 Dec 2026 08:23:26 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfYg1-00000007SY5-1X13
	for linux-amlogic@bombadil.infradead.org;
	Mon, 21 Dec 2026 08:23:25 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:Content-Type
	:In-Reply-To:References:Cc:To:Subject:Reply-To:From:MIME-Version:Date:
	Message-ID:Sender:Content-ID:Content-Description;
	bh=JHYUzPb/1UfkG3XyodiY3Okss8A3BJSv1gTodsM8ET4=; b=qTpBUqdOo/THNIn0JI+i0BD4fW
	z7ogg/PaymXFH/7niXS++QQPvPAgwdYS//MXTMhoa/0dLFGjaChoMXt/xOeW3bAKXwSW5QT+oAb6j
	SndnCm34uXFvDBeqKCD4C9fp6pNl7c9/xQeFct02aKDtVca6gAmUphfUIJbhEFsbmCLawwaaPCDul
	/uIncm+QW8QJlLvfUtU+jDSgDS/8X/0Du81+ye1C1wEVFejDyifqToXtkVcXkfTlHUA7Bz4PguZdL
	TQjNIS4LWag0o0XEoHfpJpbtegpgWVRV8QEhVJJK7b02Ck6dwe19iLYrPsb1+SKDGex/15XYnC0pU
	A6hGoiaA==;
Received: from mail-wm1-x334.google.com ([2a00:1450:4864:20::334])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfYfx-0000000AHiL-2hKO
	for linux-amlogic@lists.infradead.org;
	Mon, 21 Dec 2026 08:23:23 +0000
Received: by mail-wm1-x334.google.com with SMTP id 5b1f17b1804b1-4bd92ae9808so29865905e9.0
        for <linux-amlogic@lists.infradead.org>; Mon, 21 Dec 2026 00:23:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797841400; x=1798446200; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JHYUzPb/1UfkG3XyodiY3Okss8A3BJSv1gTodsM8ET4=;
        b=rnFT8u/VOlK2O1ubXuy8x9swN4vyZ6jTVFIRcKlqxeotWDCTWFlki7aHU7EJ4sH7NH
         oLsBsVw9McIWj87fQEOKEYw5+0Ev299/UhYLy6B5EIV6rNdjKfuH+Ar/TZKIO6qoYbvY
         ek3sLN5B30nKT/vyMqaMmQE+ehtop/qcfLzcaWGcwn12lIH/5CsCtfaBPTSvnamZtb9t
         7qcm5OcHZlzShRP7wNqz2NgJdzB3jd9rMgh9eGThS75XZeMcFaIcPzbubcPDY0h75Mq/
         b4k+kuBtuTOAaLKg2P0Tar65Wg72BxZD7kGen7FkNrJAOpEBS5H5JTeRQh12ZFlWMj5Q
         mujg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797841400; x=1798446200;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JHYUzPb/1UfkG3XyodiY3Okss8A3BJSv1gTodsM8ET4=;
        b=hnAx42p3eaYqafA79w4UPEgBUL9Vbhz3SkiOuOfoml1WOCVh7YHqD7TkM+72yVIifk
         zXMxRh0STw69aEjBCcp9k/OF+wZlESPhJxyZhRrDvDrh2TkRfgu3T/2mxRqgUqxyjUTz
         8gn6tI28A7EqjVpzwUp2hHWROlGwMNNkmYq1+JWnTYTTYHPxWW+4FSV8dD4TO72glENu
         722vi5HEooBV2bwmernHwIE4oZ4Ez5VHHS1Tr8XabMGrdGCLW/O/8I2CSSEN+f+v55OG
         9qSKWhGRhFg162thjJMT48UNGD8PsLRtoxkAlvPPHktTpOEDgCuxdmYkdms+nOKU1Ts6
         QbpA==
X-Forwarded-Encrypted: i=1; AL+hErGh6lph5zP7QY5cv94pGycSna3+DVYIvZCwxmSJbIRYe5ruejm8BB66qkQWhly7Zl5Hwg62rWqEbznoNbf5@lists.infradead.org
X-Gm-Message-State: AB4q+uGSLp7qP+cusrlvSOUjB8vYuQNUoPuHrfFrGWy69A9nfyhxYQdo
	zp7IxhbdZi5tgLH61iLohePoGAP5E5yW+azk+jKSSMzWnNb3Zfkpi2zJSOqKx4bZiY0=
X-Gm-Gg: AZFdTZcYIv1YHVyXFFrNxXKYzgD8aWbBwQ91hbXVr0Ju5CGCZYaHOqD8V5LP9cA7L25
	8uTqMREIVE8pCuhvTxq1JlLJmtwTTgOgbbdE9t1mNMA27hAlZREicbD0hKoay4PF6YMGBde6dXg
	lwO88zy0Xc5ue6By44FNF6SwJtfNYI6wBaDqBUMaG3VqIdDN9SY0ytWZxZaGJNWhMiwbUJdu8Or
	/3DvHN6IW96onm49U2pB/hE9Bum2ch/YkQt5Tg/GgJS16eAP+9QJtuBCpjKdwIeJqmJzfi54RPF
	5xH3NhWOG2I/qx5LUt14kpbK7ynp9yLGZI16PP6ryVuTfuw3DtD4yztv5JEg1q1+gwQbjd1qEbP
	9kvuMsZBIC+YxDWIhiMzB/V2v0IlKdzE5MCSSHxukyrcu/3vHSy0RnTMBcYK3esUtbGjPmqMuBj
	/YWkeOsQ1+dVgeKw7qYXfVpebvR0ExvR6IA8l8OHPECjQDd6pUyRnGCiOjUBhAJ6g7smVpidHH9
	AIr+hnbsfeAt1+kXRTCnYEWU7J3V7APNXmu0EjBqf3qThJlZHsZ3uUiK1o85biDLY4uROJipXPy
	vXeMX2QVXX9XpNfKWuxSEcwGNALnFFrDyMQexrQUyz/YLbiflM2yQ+IliS0AB878qMJvUP1xexH
	vGWMIUgPjOlj9ooYsr5X3eLt+mFI=
X-Received: by 2002:a05:600c:8a18:b0:4bd:828c:2304 with SMTP id 5b1f17b1804b1-4bdb27346aamr76005165e9.1.1797841398780;
        Mon, 21 Dec 2026 00:23:18 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:85d4:5b9c:aaa:9d14? ([2a01:e0a:106d:1080:85d4:5b9c:aaa:9d14])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdc3a3fc58sm40825185e9.13.2026.12.21.00.23.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 00:23:18 -0800 (PST)
Message-ID: <e77a63e6-ec01-41f2-9e59-8e46cbc385c5@linaro.org>
Date: Mon, 21 Dec 2026 09:23:17 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH 2/2] phy: amlogic: phy-meson-g12a-usb2: Add SC2 support
To: msingh2127@gmail.com, Vinod Koul <vkoul@kernel.org>,
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>
Cc: Kevin Hilman <khilman@baylibre.com>, Jerome Brunet
 <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org,
 linux-phy@lists.infradead.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261220-sc2-phy-v1-0-302c33ba949c@gmail.com>
 <20261220-sc2-phy-v1-2-302c33ba949c@gmail.com>
Content-Language: en-US, fr
Autocrypt: addr=neil.armstrong@linaro.org; keydata=
 xsBNBE1ZBs8BCAD78xVLsXPwV/2qQx2FaO/7mhWL0Qodw8UcQJnkrWmgTFRobtTWxuRx8WWP
 GTjuhvbleoQ5Cxjr+v+1ARGCH46MxFP5DwauzPekwJUD5QKZlaw/bURTLmS2id5wWi3lqVH4
 BVF2WzvGyyeV1o4RTCYDnZ9VLLylJ9bneEaIs/7cjCEbipGGFlfIML3sfqnIvMAxIMZrvcl9
 qPV2k+KQ7q+aXavU5W+yLNn7QtXUB530Zlk/d2ETgzQ5FLYYnUDAaRl+8JUTjc0CNOTpCeik
 80TZcE6f8M76Xa6yU8VcNko94Ck7iB4vj70q76P/J7kt98hklrr85/3NU3oti3nrIHmHABEB
 AAHNKk5laWwgQXJtc3Ryb25nIDxuZWlsLmFybXN0cm9uZ0BsaW5hcm8ub3JnPsLAkQQTAQoA
 OwIbIwULCQgHAwUVCgkICwUWAgMBAAIeAQIXgBYhBInsPQWERiF0UPIoSBaat7Gkz/iuBQJk
 Q5wSAhkBAAoJEBaat7Gkz/iuyhMIANiD94qDtUTJRfEW6GwXmtKWwl/mvqQtaTtZID2dos04
 YqBbshiJbejgVJjy+HODcNUIKBB3PSLaln4ltdsV73SBcwUNdzebfKspAQunCM22Mn6FBIxQ
 GizsMLcP/0FX4en9NaKGfK6ZdKK6kN1GR9YffMJd2P08EO8mHowmSRe/ExAODhAs9W7XXExw
 UNCY4pVJyRPpEhv373vvff60bHxc1k/FF9WaPscMt7hlkbFLUs85kHtQAmr8pV5Hy9ezsSRa
 GzJmiVclkPc2BY592IGBXRDQ38urXeM4nfhhvqA50b/nAEXc6FzqgXqDkEIwR66/Gbp0t3+r
 yQzpKRyQif3OwE0ETVkGzwEIALyKDN/OGURaHBVzwjgYq+ZtifvekdrSNl8TIDH8g1xicBYp
 QTbPn6bbSZbdvfeQPNCcD4/EhXZuhQXMcoJsQQQnO4vwVULmPGgtGf8PVc7dxKOeta+qUh6+
 SRh3vIcAUFHDT3f/Zdspz+e2E0hPV2hiSvICLk11qO6cyJE13zeNFoeY3ggrKY+IzbFomIZY
 4yG6xI99NIPEVE9lNBXBKIlewIyVlkOaYvJWSV+p5gdJXOvScNN1epm5YHmf9aE2ZjnqZGoM
 Mtsyw18YoX9BqMFInxqYQQ3j/HpVgTSvmo5ea5qQDDUaCsaTf8UeDcwYOtgI8iL4oHcsGtUX
 oUk33HEAEQEAAcLAXwQYAQIACQUCTVkGzwIbDAAKCRAWmrexpM/4rrXiB/sGbkQ6itMrAIfn
 M7IbRuiSZS1unlySUVYu3SD6YBYnNi3G5EpbwfBNuT3H8//rVvtOFK4OD8cRYkxXRQmTvqa3
 3eDIHu/zr1HMKErm+2SD6PO9umRef8V82o2oaCLvf4WeIssFjwB0b6a12opuRP7yo3E3gTCS
 KmbUuLv1CtxKQF+fUV1cVaTPMyT25Od+RC1K+iOR0F54oUJvJeq7fUzbn/KdlhA8XPGzwGRy
 4zcsPWvwnXgfe5tk680fEKZVwOZKIEuJC3v+/yZpQzDvGYJvbyix0lHnrCzq43WefRHI5XTT
 QbM0WUIBIcGmq38+OgUsMYu4NzLu7uZFAcmp6h8g
Organization: Linaro
In-Reply-To: <20261220-sc2-phy-v1-2-302c33ba949c@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_082322_083272_D869925B 
X-CRM114-Status: GOOD (  19.25  )
X-Spam-Score: -0.2 (/)
X-BeenThere: linux-amlogic@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-amlogic.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-amlogic/>
List-Post: <mailto:linux-amlogic@lists.infradead.org>
List-Help: <mailto:linux-amlogic-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-amlogic>,
 <mailto:linux-amlogic-request@lists.infradead.org?subject=subscribe>
Reply-To: Neil Armstrong <neil.armstrong@linaro.org>
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Sender: "linux-amlogic" <linux-amlogic-bounces@lists.infradead.org>
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gMTIvMjAvMjYgMTQ6MjYsIE1heWFuayBSYXV0IHZpYSBCNCBSZWxheSB3cm90ZToKPiBGcm9t
OiBNYXlhbmsgUmF1dCA8bXNpbmdoMjEyN0BnbWFpbC5jb20+Cj4gCj4gVGhlIEFtbG9naWMgU0My
IChTOTA1WDQpIFVTQjIgUEhZIG5lZWRzIHRoZSBQTEwgRENPIGNsb2NrIHNlbGVjdCBiaXQKPiBz
ZXQgaW4gUjE4LCBhcyBvbiBBMSBhbmQgUzQuIEFtbG9naWMncyBTQzIgZGV2aWNlIHRyZWUgc3Bl
Y2lmaWVzCj4gMHhhYzVmNjllNSBmb3IgUjE4LCBlZGdlLWRyaXZlIHRyaW0gMyBpbiBSMjAgYW5k
IDB4NzgwMDAgaW4gUjEzLgo+IFVzZSB0aGUgRzEyQSB0dW5pbmcgcGF0aCB3aXRoIHRoZSBhZGRp
dGlvbmFsIERDTyBiaXQgcmF0aGVyIHRoYW4gdGhlCj4gUzQgZWRnZS1kcml2ZSB0cmltIGFuZCBk
aXNjb25uZWN0IHRocmVzaG9sZC4KPiAKPiBLZWVwIHRoZSBHMTJBIFI0IGNhbGlicmF0aW9uIHNl
dHRpbmcgKDB4MDgwZjBmMGYpIHVzZWQgZHVyaW5nIFVTQgo+IHBlcmlwaGVyYWwgdGVzdGluZy4g
VGhlIHZlbmRvciBEVCBsaXN0cyAweDA4MDAwZmZmIGZvciBwbGwtc2V0dGluZy01Owo+IHRoZSB0
d28gdmFsdWVzIGFyZSBub3QgaWRlbnRpY2FsLgo+IAo+IEV4dGVuZCB0aGUgUzQgc3VwcG9ydCBh
ZGRlZCBieSBDaHJpc3RpYW4gU3RlZmFuIEvDtnbDqXItRHJheGwuCj4gCj4gTGluazogaHR0cHM6
Ly9uZXN0LW9wZW4tc291cmNlLmdvb2dsZXNvdXJjZS5jb20vbWFuaWZlc3RfcmVwb3Mva2VybmVs
LysvMzgyNjk0NGE5MTYwYjZlOWI4Y2M4ODNkOTY5NmJjNTE2ZjRjZjAxOS9hcmNoL2FybTY0L2Jv
b3QvZHRzL2FtbG9naWMvbWVzb24tc2MyLmR0c2kjNzA0Cj4gU2lnbmVkLW9mZi1ieTogTWF5YW5r
IFJhdXQgPG1zaW5naDIxMjdAZ21haWwuY29tPgo+IC0tLQo+ICAgZHJpdmVycy9waHkvYW1sb2dp
Yy9waHktbWVzb24tZzEyYS11c2IyLmMgfCAxNSArKysrKysrKysrKy0tLS0KPiAgIDEgZmlsZSBj
aGFuZ2VkLCAxMSBpbnNlcnRpb25zKCspLCA0IGRlbGV0aW9ucygtKQo+IAo+IGRpZmYgLS1naXQg
YS9kcml2ZXJzL3BoeS9hbWxvZ2ljL3BoeS1tZXNvbi1nMTJhLXVzYjIuYyBiL2RyaXZlcnMvcGh5
L2FtbG9naWMvcGh5LW1lc29uLWcxMmEtdXNiMi5jCj4gaW5kZXggNWZlOWQ0ODRkMzQ5Li4zNDk4
NTljMmNiY2UgMTAwNjQ0Cj4gLS0tIGEvZHJpdmVycy9waHkvYW1sb2dpYy9waHktbWVzb24tZzEy
YS11c2IyLmMKPiArKysgYi9kcml2ZXJzL3BoeS9hbWxvZ2ljL3BoeS1tZXNvbi1nMTJhLXVzYjIu
Ywo+IEBAIC0xNTEsNiArMTUxLDcgQEAgZW51bSBtZXNvbl9zb2NfaWQgewo+ICAgCU1FU09OX1NP
Q19HMTJBICA9IDAsCj4gICAJTUVTT05fU09DX0ExLAo+ICAgCU1FU09OX1NPQ19TNCwKPiArCU1F
U09OX1NPQ19TQzIsCj4gICB9Owo+ICAgCj4gICBzdHJ1Y3QgcGh5X21lc29uX2cxMmFfdXNiMl9w
cml2IHsKPiBAQCAtMjIyLDkgKzIyMywxMSBAQCBzdGF0aWMgaW50IHBoeV9tZXNvbl9nMTJhX3Vz
YjJfaW5pdChzdHJ1Y3QgcGh5ICpwaHkpCj4gICAJLyoKPiAgIAkgKiBUaGUgUzQgc2hhcmVzIHRo
ZSBBMSdzIE1QTEwgcHJvZ3JhbW1pbmc6IGl0cyBzdG9jayAicGxsLXNldHRpbmctMyIKPiAgIAkg
KiAoMHhhYzVmNjllNSkgaXMgdGhlIEcxMkEgUjE4IHZhbHVlIHdpdGggTVBMTF9EQ09fQ0xLX1NF
TCAoYml0IDEzKQo+IC0JICogc2V0LCB3aGljaCBpcyBleGFjdGx5IHdoYXQgdGhlIEExIHBhdGgg
YWRkcyBoZXJlLgo+ICsJICogc2V0LCB3aGljaCBpcyBleGFjdGx5IHdoYXQgdGhlIEExIHBhdGgg
YWRkcyBoZXJlLiBUaGUgU0MyIHVzZXMgdGhlCj4gKwkgKiBzYW1lIHZhbHVlLgo+ICAgCSAqLwo+
IC0JaWYgKHByaXYtPnNvY19pZCA9PSBNRVNPTl9TT0NfQTEgfHwgcHJpdi0+c29jX2lkID09IE1F
U09OX1NPQ19TNCkKPiArCWlmIChwcml2LT5zb2NfaWQgPT0gTUVTT05fU09DX0ExIHx8IHByaXYt
PnNvY19pZCA9PSBNRVNPTl9TT0NfUzQgfHwKPiArCSAgICBwcml2LT5zb2NfaWQgPT0gTUVTT05f
U09DX1NDMikKPiAgIAkJdmFsdWUgfD0gUEhZX0NUUkxfUjE4X01QTExfRENPX0NMS19TRUw7Cj4g
ICAKPiAgIAlyZWdtYXBfd3JpdGUocHJpdi0+cmVnbWFwLCBQSFlfQ1RSTF9SMTgsIHZhbHVlKTsK
PiBAQCAtMjU1LDcgKzI1OCw3IEBAIHN0YXRpYyBpbnQgcGh5X21lc29uX2cxMmFfdXNiMl9pbml0
KHN0cnVjdCBwaHkgKnBoeSkKPiAgIAkJdmFsdWUgfD0gRklFTERfUFJFUChQSFlfQ1RSTF9SMjBf
VVNCMl9FREdFX0RSVl9UUklNXzFfMCwgMyk7Cj4gICAJcmVnbWFwX3dyaXRlKHByaXYtPnJlZ21h
cCwgUEhZX0NUUkxfUjIwLCB2YWx1ZSk7Cj4gICAKPiAtCWlmIChwcml2LT5zb2NfaWQgPT0gTUVT
T05fU09DX0cxMkEpCj4gKwlpZiAocHJpdi0+c29jX2lkID09IE1FU09OX1NPQ19HMTJBIHx8IHBy
aXYtPnNvY19pZCA9PSBNRVNPTl9TT0NfU0MyKQo+ICAgCQlyZWdtYXBfd3JpdGUocHJpdi0+cmVn
bWFwLCBQSFlfQ1RSTF9SNCwKPiAgIAkJCSAgICAgRklFTERfUFJFUChQSFlfQ1RSTF9SNF9DQUxJ
Ql9DT0RFXzdfMCwgMHhmKSB8Cj4gICAJCQkgICAgIEZJRUxEX1BSRVAoUEhZX0NUUkxfUjRfQ0FM
SUJfQ09ERV8xNV84LCAweGYpIHwKPiBAQCAtMjk2LDcgKzI5OSw3IEBAIHN0YXRpYyBpbnQgcGh5
X21lc29uX2cxMmFfdXNiMl9pbml0KHN0cnVjdCBwaHkgKnBoeSkKPiAgIAkJdmFsdWUgfD0gRklF
TERfUFJFUChQSFlfQ1RSTF9SM19IU0RJQ19SRUYsIDEpOwo+ICAgCXJlZ21hcF93cml0ZShwcml2
LT5yZWdtYXAsIFBIWV9DVFJMX1IzLCB2YWx1ZSk7Cj4gICAKPiAtCWlmIChwcml2LT5zb2NfaWQg
PT0gTUVTT05fU09DX0cxMkEpIHsKPiArCWlmIChwcml2LT5zb2NfaWQgPT0gTUVTT05fU09DX0cx
MkEgfHwgcHJpdi0+c29jX2lkID09IE1FU09OX1NPQ19TQzIpIHsKPiAgIAkJLyogQW5hbG9nIFNl
dHRpbmdzICovCj4gICAJCXJlZ21hcF93cml0ZShwcml2LT5yZWdtYXAsIFBIWV9DVFJMX1IxNCwg
MCk7Cj4gICAJCXJlZ21hcF93cml0ZShwcml2LT5yZWdtYXAsIFBIWV9DVFJMX1IxMywKPiBAQCAt
MzkxLDYgKzM5NCwxMCBAQCBzdGF0aWMgY29uc3Qgc3RydWN0IG9mX2RldmljZV9pZCBwaHlfbWVz
b25fZzEyYV91c2IyX29mX21hdGNoW10gPSB7Cj4gICAJCS5jb21wYXRpYmxlID0gImFtbG9naWMs
czQtdXNiMi1waHkiLAo+ICAgCQkuZGF0YSA9ICh2b2lkICopTUVTT05fU09DX1M0LAo+ICAgCX0s
Cj4gKwl7Cj4gKwkJLmNvbXBhdGlibGUgPSAiYW1sb2dpYyxzYzItdXNiMi1waHkiLAo+ICsJCS5k
YXRhID0gKHZvaWQgKilNRVNPTl9TT0NfU0MyLAo+ICsJfSwKPiAgIAl7IC8qIFNlbnRpbmVsICov
IH0KPiAgIH07Cj4gICBNT0RVTEVfREVWSUNFX1RBQkxFKG9mLCBwaHlfbWVzb25fZzEyYV91c2Iy
X29mX21hdGNoKTsKPiAKClJldmlld2VkLWJ5OiBOZWlsIEFybXN0cm9uZyA8bmVpbC5hcm1zdHJv
bmdAbGluYXJvLm9yZz4KClRoYW5rcywKTmVpbAoKX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX18KbGludXgtYW1sb2dpYyBtYWlsaW5nIGxpc3QKbGludXgtYW1s
b2dpY0BsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxt
YW4vbGlzdGluZm8vbGludXgtYW1sb2dpYwo=
