Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80179606A31A
	for <linux-amlogic@archiver.kernel.org>; Mon, 21 Dec 2026 08:22:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IWElZpNm;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=OZb3DHfZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:Reply-To:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:References:Cc:To:Subject:
	From:MIME-Version:Date:Message-ID:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=TfdGm25hKsiXPP0oX34YvL0QbcVLSzQLvLQw6U185cM=; b=IWElZpNmWaYZmj5h4gcafwel9u
	fbNAb85Qov54AKkfFwZVdqRmpcahOf+hvE7YgrQh85WsPiBUys+yfE1vZwFP0V/3ENJWsKDGWY9kT
	c9oNRY590oYlwyx//UknuXEk3aoi8bRa9Fizmyp5rV5EuvIT0zc/gu3BQntjWY10bHhQNZjlU63qY
	4jK3UCDhChKgfNQM2EaaZFcyfaMZaosOVeGVi4v0T/ZX9seW4DDZ4mjNKArvh9CtIQOuwcD8RGej5
	eJSNBjfQ0jTIi5ZD279CR8H+gdY4YgD3hATW3ah7IW6C/4jTVG5iA6vGpcM2FlkSELtdy2qoyCzAT
	kAiKMNxg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfYf8-00000007SO7-1opB;
	Mon, 21 Dec 2026 08:22:30 +0000
Received: from mail-wr1-x42a.google.com ([2a00:1450:4864:20::42a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfYf3-00000007SMo-3bID
	for linux-amlogic@lists.infradead.org;
	Mon, 21 Dec 2026 08:22:29 +0000
Received: by mail-wr1-x42a.google.com with SMTP id ffacd0b85a97d-4efcbe2087dso495187f8f.3
        for <linux-amlogic@lists.infradead.org>; Mon, 21 Dec 2026 00:22:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797841344; x=1798446144; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rJKc6DrIRjOsKqkTYWHJp2oden6LJTdvXEHLCWxqS7g=;
        b=OZb3DHfZnXMmHqJxThQ8eKWsdyYN7TVe6+LajjJNXrgpMxfyKEagFqH8lyVwOk6EHZ
         H0VyHa5dkDFXwbydedNWwTcKY+usQT7UhwdzrqBp0KlsH/fFfd+T1wZe5KeoDe3nbNx6
         vppHM9ipSsIT4QlgaR5WlXuVlkr8EgM7LbuHshUw7uPUzokbOYcajHyJRdseZY/fKFNu
         F3XWNs6dWLtHpfrwMmIDItsxX8u7e0pz/OB5HTiraQGSDL92gb23W+q31UKpCFdlkwgQ
         /05Ku7tuJLsodJXmGb95D6pu01Bv0pQHox5kMrfR3CyS70UplYJIS3+OrL09FBctU2dj
         Lytw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797841344; x=1798446144;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rJKc6DrIRjOsKqkTYWHJp2oden6LJTdvXEHLCWxqS7g=;
        b=JzVpjXUDBl0DjakQJctqjBzIWfTSnI6ssBARtuBldynAQeTzFPxqe0kW+TVkWz8moN
         1+YStMiLwhBEigTxabLE2lnUuNiwaokvEtdAWckZ/jeMPpbaDl8aIqeRNRg7lWg1U3X/
         9wZrjNfEa+28Aaxo8P/lnCHnNDtstoSm8uyyUZdoU7MwMCpxakAChWWYY5DPZspo40Qz
         1jiwN05v7DSG3gaT4BnoylXkUpxQUwfIVKKjCXK2czugj0m52QFv5GLp1BnEPhPvQ4Xo
         ITP86NC3gYykYhgLkOnKf5D6vXoybxoswpTR3RXEDrJlp/lzP7ywiM6yqObBuhedSHP+
         C30w==
X-Forwarded-Encrypted: i=1; AL+hErH/Drm6ejFPpPM+XDkgUpNtjiZAqF/932ov6Ro9nqfljvBLQB1BXG8nLIz1iOY1+9hekzxohcWOapGZMglJ@lists.infradead.org
X-Gm-Message-State: AB4q+uH9E1zgZ3ZsCyRnvIaF+dX7qeHobRti/HPHITBjKkuVbLAiPJL+
	P17okvnVAI4e/8AKWDCZjNvoylA5+9GpZ4vCHUlS5Uo+xEt4gLFlLRQQBpoeDycEbYo=
X-Gm-Gg: AZFdTZdou9lUikl8UZ00DuRK8vRiMUtogY6OtKNwM1+T2CxwB5jj9S5XBTaBZ/EM49S
	8uDD1qPuScqUpje4w/cR5+0y01G4WFy5gnrHtzYR9U5oKYIEj6V0qX/msAS4mJOUuFnLnMmu11u
	uw8DRs7PZxFPdXVMlGV17yCiSLU9B0nyqQRym14q0Xy/jkl4gbZp/HP3h44NNDPwx0Y2VrGtcos
	QGoMhTAhco/G1R3bNa2uBCKzPD/R2pqTuh1D4jEB/y7suYyNUtiD5gtt5bjj+btBIX6+/78pnta
	XJ+Kt2Xa1zzc5EOXOMAhUFLnLzKsooY3R1TyJ/HQPajslVD17Ves2+pojJkx/+CDO6K8RGshxrc
	m6DeX4RGPCrwdt0L2zEbO6RdsqAtnVBi2hCOCIvTYZsrHzDpqjTcIAqbpQ1QlFRUt/OhkMVm2Nl
	f18NRW9pHCwQRoABicV/7St+LALfhHcu3eBLya58GxyCmUx3pv5hfFC5T0LASkEu78Pvw6ngJSz
	tuvuc3BHYKh8BBsLKIcNCmDJwndZS0dFKc04MGkhZ0LXhYOg+ye+v39oSeEg0h9jLvCJWbFC0mO
	yB/TzrInyhNvAc/SeXJCZTNAvyL6sMF+xIMrXVyoOEiYpOLteUog9vTh1ceeZeppA8+gmRlDbz2
	RRmMD1fRp5VfzAbWiUYOjV2bx9gw=
X-Received: by 2002:a5d:5f50:0:b0:4ec:a50f:faf6 with SMTP id ffacd0b85a97d-4eef4221518mr10337577f8f.6.1797841343469;
        Mon, 21 Dec 2026 00:22:23 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:85d4:5b9c:aaa:9d14? ([2a01:e0a:106d:1080:85d4:5b9c:aaa:9d14])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4521088f8f.6.2026.12.21.00.22.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 00:22:23 -0800 (PST)
Message-ID: <2dfa6750-b451-4989-960a-20e7958cc723@linaro.org>
Date: Mon, 21 Dec 2026 09:22:22 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH 1/2] soc: amlogic: meson-gx-socinfo: Add SC2 and S905X4
To: msingh2127@gmail.com, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>
Cc: Kevin Hilman <khilman@baylibre.com>, Jerome Brunet
 <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-amlogic@lists.infradead.org, linux-kernel@vger.kernel.org
References: <20261220-sc2-soc-v1-0-0aa7688ec65a@gmail.com>
 <20261220-sc2-soc-v1-1-0aa7688ec65a@gmail.com>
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
In-Reply-To: <20261220-sc2-soc-v1-1-0aa7688ec65a@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_002225_947991_27215471 
X-CRM114-Status: GOOD (  10.03  )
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/20/26 14:22, Mayank Raut via B4 Relay wrote:
> From: Mayank Raut <msingh2127@gmail.com>
> 
> Add the SC2 SoC family (major id 0x32) and its S905X4 package
> (package id 0x2), as reported by the chip: "Revision 32:d (2:a)".
> 
> Signed-off-by: Mayank Raut <msingh2127@gmail.com>
> ---
>   drivers/soc/amlogic/meson-gx-socinfo.c | 2 ++
>   1 file changed, 2 insertions(+)
> 
> diff --git a/drivers/soc/amlogic/meson-gx-socinfo.c b/drivers/soc/amlogic/meson-gx-socinfo.c
> index c20f685e56f9..5e85690c60a6 100644
> --- a/drivers/soc/amlogic/meson-gx-socinfo.c
> +++ b/drivers/soc/amlogic/meson-gx-socinfo.c
> @@ -41,6 +41,7 @@ static const struct meson_gx_soc_id {
>   	{ "G12B", 0x29 },
>   	{ "SM1", 0x2b },
>   	{ "A1", 0x2c },
> +	{ "SC2", 0x32 },
>   	{ "T7", 0x36 },
>   	{ "S4", 0x37 },
>   	{ "A5", 0x3c },
> @@ -84,6 +85,7 @@ static const struct meson_gx_package_id {
>   	{ "S905X3", 0x2b, 0x10, 0x3f },
>   	{ "S905D3", 0x2b, 0x30, 0x3f },
>   	{ "A113L", 0x2c, 0x0, 0xf8 },
> +	{ "S905X4", 0x32, 0x2, 0xf },
>   	{ "S805X2", 0x37, 0x2, 0xf },
>   	{ "S905Y4", 0x37, 0x3, 0xf },
>   	{ "C308L", 0x3d, 0x1, 0xf },
> 

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil

_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
