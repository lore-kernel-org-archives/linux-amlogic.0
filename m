Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE02E606A330
	for <linux-amlogic@archiver.kernel.org>; Tue,  8 Dec 2026 16:30:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RCSlve9d;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=b8etDvqX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:Reply-To:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:References:Cc:To:Subject:
	From:MIME-Version:Date:Message-ID:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=FT8oOuTQtc4KG/9DheuMxkOtlkU4iLQymY8NCfTAlpM=; b=RCSlve9dozG6y6Gd5jtvCKlg1v
	NAD9E6XT8pPfSVLl7bpI6MXFo06EfLfZI+vpQoSZ1hI+mXcDLXaOHoBnoj9fIv9T/yJg6NoAPpIEH
	/xoUwQian9PxLchMSY3WHEgEB1VMzMyT15EpyW9eo4rus8Z4yolkFDjMvYTb3zuynEeDHJ8g0LOwK
	lv/40Ggng34+/QL6+Wi1tOuubAerTpl0XsMj7tc88b5yXCoZZbOTpStF0ynQObP+//ZDZTPCiEi90
	SS3MHwlp8EUitUBLybGKzsOKf2U+kae6dazFc7r3EOqaaAS4LUHUwOMSALi5O6skrupBWRl/ihIwY
	KJ+/3y9g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xay5G-00000009bsX-305e;
	Tue, 08 Dec 2026 16:30:30 +0000
Received: from mail-wm1-x334.google.com ([2a00:1450:4864:20::334])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xay5A-00000009bqm-41w0
	for linux-amlogic@lists.infradead.org;
	Tue, 08 Dec 2026 16:30:27 +0000
Received: by mail-wm1-x334.google.com with SMTP id 5b1f17b1804b1-4bc0b273d2dso5050125e9.3
        for <linux-amlogic@lists.infradead.org>; Tue, 08 Dec 2026 08:30:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796747422; x=1797352222; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SYUzFSQski828FNustkrDB6qGfqwB792NERMtLs/0nc=;
        b=b8etDvqXU07rSX2AYLrrK5dDDynvAeofCkclEUYu4E2tUYSs/CUhbkxZNgRXBVK9GS
         EfWldVVYGRIaJR+uhPPB8xiSX/stdSk22tBNGm/eWpUmRO5B4qtQ/gbBbmAJUnMcs8YM
         LsJLggqeDCK97nCzD3rqpi1epP4pBIOYbOmz4XucrWknXWMufYXcTa7iewvQPYYA7pMk
         vSmVTSkPhTg21kum+IFaDa5Elz6Mdg3jLbfkNd7r0djsiB2RW0HYkDfMhHZEUCpeigkQ
         M6ZAnLHI1DplP9q/yq2ofkNMmKBw7cnEMBZSR6XFFUQfcdDxNPYlyk0HwEl+HwAwgAUZ
         wT9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796747422; x=1797352222;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SYUzFSQski828FNustkrDB6qGfqwB792NERMtLs/0nc=;
        b=PqB0xC8kvvNKpoMiRhQXAbX6GbSV5NLk/CWUk6K3wHSLzxtFLRer9j0z85BRQIGmAv
         06UnTtTUtipPynBAcr0uQDxASsvHLvMn/u+hQdCAgMgGZNFne2+fRq9X+AcMrlFeqonR
         4TJGYNuIE3pkwOScYQ9WUr6qJlXqXrdk8RkkuxG3xuQstSvybM72E6YQCDJfqeJ1AaeC
         3DC7XqvgiDVUMyYKLuj83Bs3pIr9iq1A/gFGHGYJHekIavUMC4Z/2QGmSd8uEJ0FgCV5
         0B+nE8IUxeuRQW9q2pPph10Yw5DbjYkLxl06Z6wzUI5dv35Y0oXOzQSc5jeXH9pe81rS
         KAKg==
X-Forwarded-Encrypted: i=1; AL+hErGfJlykGkCPkZtOfb7z9RkfXDtYr5JvwYLm1fusF81nmCe4wCBoZNLW5iRxCd66s+/x0LAJU1L3tfrllAfR@lists.infradead.org
X-Gm-Message-State: APuU4Z/7ZF0qqkdwX/b0aWyuCk4RSRKUEQL69CYEpVUBxHdO8pdpjiH4
	tkLnzcP7NIsE27cTrUeqRJJAhNdPXHtBteHWrnrIEW42CJEZEQMqXmT1NhNv3psvWvw=
X-Gm-Gg: AZFdTZcCtmxdpdS5VRhnz8NTqw6fJJjIHKUoFnIadzkenWWcmiGd6Z9N1Q3T/uXVrse
	Qq2C4MU5bhey6PBcOcP9z+r4sV+6ZSQd618yAo1xXc9iHEMHzOeu2T2DLQQOtoVSQkMGmH4AZOa
	gR2o/Rc46oV2Lrvry0yygG5YrBuVuHi7gNmdA3x/E3zEyalgN+GX355Ju6902aJPP4Hn4L/a40l
	BaL25ZBbsAKP3sdTIyNsMX8XL2vELJv5++NfGqwqhOkx78+SR9xpUTLhDI0p3ktyy0i0FdTkT/f
	fUo6X+9wZ7CSt0SeqKlrxhkQyuZTwWVMKQuRnbhyU9MrBJi769WfzpsNS5YjwecD8U/4XB5eRlW
	GUA9BUq8s5D8OwHGZb3tRNLmvhI+BB8L8ZAzqA1YDypbjlEdb+vKICRFFNeAMk7LB8MsTviF4fY
	zxIMD4I+4ELriKu0MCuzcw/qkZAyxkwqzZcHGa48NOhBXRwTYioIYp+KN5ZtTSkzuVjKPIebQWu
	gxzvvTLlpeUi10SznQHlrlecyq9eJMPVCfLgRzWrfYo1F7BIubI5uY5inauVa4FcGhh2QC8SkNQ
	5L88YIel1VdlTUbwZuYDrgCt0dEYF35LishZZnBeMqfaZzbbC7BEwVT3vz2Px6mMOPm7+Wt3L+N
	hDdupGF86
X-Received: by 2002:a05:600d:82e1:b0:4bb:6a5a:7824 with SMTP id 5b1f17b1804b1-4bbeb8eece0mr307303495e9.30.1796747408638;
        Tue, 08 Dec 2026 08:30:08 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:9658:bcbe:d2cc:2ab5? ([2a01:e0a:106d:1080:9658:bcbe:d2cc:2ab5])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06bd2e70sm82405665e9.8.2026.12.08.08.30.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 08:30:08 -0800 (PST)
Message-ID: <5cdd814f-27d9-4429-8b7e-f022d232a199@linaro.org>
Date: Tue, 8 Dec 2026 17:30:07 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH] arm64: dts: amlogic: meson-g12b-odroid-n2: use FAST_READ
 for the SPI NOR
To: iav@iav.lv, Kevin Hilman <khilman@baylibre.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org,
 linux-kernel@vger.kernel.org
References: <20261207-b4-n2-spi-nor-fast-read-v1-1-43ca235e658c@iav.lv>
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
In-Reply-To: <20261207-b4-n2-spi-nor-fast-read-v1-1-43ca235e658c@iav.lv>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_083025_052942_28EF47D7 
X-CRM114-Status: GOOD (  14.79  )
X-Spam-Score: -2.1 (--)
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
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "linux-amlogic" <linux-amlogic-bounces@lists.infradead.org>
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/7/26 19:04, Igor Velkov via B4 Relay wrote:
> From: Igor Velkov <iav@iav.lv>
> 
> The MX25U6435F is rated for 104 MHz with FAST_READ (0Bh) but 50 MHz
> with READ (03h). The node asks for 104 MHz without m25p,fast-read, so
> the SPI NOR core reads with 03h above its rating: on ODROID-N2+ at
> 111 MHz, 36 of 50 4 KiB blocks read back wrong.
> 
> Set m25p,fast-read. 0Bh read 200 of 200 blocks correctly at both
> 111 MHz and 74 MHz, the rate spifc picks once its divider rounds up.
> 
> Fixes: a084eaf3096c ("arm64: dts: meson-g12b-odroid-n2: add SPIFC controller node")
> Signed-off-by: Igor Velkov <iav@iav.lv>
> ---
> Tested with an overlay enabling spifc (eMMC at 4 bits, SW1 at SPI).
> Divider fix: e547ac8cabe6, spi for-7.5. 03h at 74 MHz also passed but
> exceeds its 50 MHz rating.
> ---
>   arch/arm64/boot/dts/amlogic/meson-g12b-odroid-n2.dtsi | 1 +
>   1 file changed, 1 insertion(+)
> 
> diff --git a/arch/arm64/boot/dts/amlogic/meson-g12b-odroid-n2.dtsi b/arch/arm64/boot/dts/amlogic/meson-g12b-odroid-n2.dtsi
> index edb7ed6b0ec0..ada12e5ae0c3 100644
> --- a/arch/arm64/boot/dts/amlogic/meson-g12b-odroid-n2.dtsi
> +++ b/arch/arm64/boot/dts/amlogic/meson-g12b-odroid-n2.dtsi
> @@ -300,6 +300,7 @@ mx25u64: flash@0 {
>   		compatible = "mxicy,mx25u6435f", "jedec,spi-nor";
>   		reg = <0>;
>   		spi-max-frequency = <104000000>;
> +		m25p,fast-read;
>   	};
>   };
>   
> 
> ---
> base-commit: 49db8ad2807a09ca535c26eaac1b4dfe13b8db9f
> change-id: 20261207-b4-n2-spi-nor-fast-read-946abf21a9c3
> 
> Best regards,

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil

_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
