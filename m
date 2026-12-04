Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2293606A322
	for <linux-amlogic@archiver.kernel.org>; Fri,  4 Dec 2026 08:16:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dCrLaXgc;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=PtMiSsV2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:Reply-To:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:References:Cc:To:Subject:
	From:MIME-Version:Date:Message-ID:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=X8OThmPvIDucXW0jyi8SakGFiOnDR9wukec2wPWoMGY=; b=dCrLaXgclMhCJtnrjfoGjzM5Os
	Qaiwp+WfuuFEpCJg7XW9aPRFNkwBIlTbCEJMU/FM//HoEmMEfm3oykj0OHu9VCwhrTN0bd10oOkIH
	2dt1v7LVuNmXgirHsYf7F3Xm3j3wm7PSgu/t4rCl4EPHO44TRvMpQG6CYz9yC/Zjp6cLiwYJM34g7
	Y6LS8Ab51OTXbzbisi/QuWjT2SDf/0fy5FM6ZLaGkEHnLl68vL0cSn+JOSGnm5CyKT+h0XHgy/70r
	7/xR6Vjg1bGh2FIbTRv5paL49JTEIyzYBnL6IB0sT8y580PhDhRBpfjlYhY6giApZfj4+xVj7Q0Nr
	a++Y+cOQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZOTO-0000000H5B3-2ZIl;
	Fri, 04 Dec 2026 08:16:54 +0000
Received: from mail-wm1-x32f.google.com ([2a00:1450:4864:20::32f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZOTK-0000000H57q-1Nsz
	for linux-amlogic@lists.infradead.org;
	Fri, 04 Dec 2026 08:16:54 +0000
Received: by mail-wm1-x32f.google.com with SMTP id 5b1f17b1804b1-4b79502c27aso5047255e9.1
        for <linux-amlogic@lists.infradead.org>; Fri, 04 Dec 2026 00:16:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796372208; x=1796977008; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YbW9SoKPis/CvqnSeFuTG033UhHFlG95yeD1bY5GAz4=;
        b=PtMiSsV2vYml2ImI1GkY/Irxr4T8s9+gu5euSvhBo3900RG9QctXMWaR3E93mfsIL2
         Vz9eGRF7jCvXAH1tMCFbQeWz2PxSi1CTWj3oZDnXbT69ag1hKmeW8Vge5p4GnPX+bfRr
         XnR0lFK5i1IFz/F8eMtXej2lsTDsCDWQj+TK5tp2C+Utvf9hWlTimAe2XWUVmHAN4pte
         xrvQa6EZ2kf6o8ZD0ZiePCDujKM9zL629amfedPie3xoJ9c80O65M3kYIHJd2d9Dp0jQ
         IZg+Hgng7L0qHywWBFlXXhk12xeH4bMXWSL8TbuXD3BIb2XaLWsVeKduJ26DoSx6JXZH
         JqAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796372208; x=1796977008;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=YbW9SoKPis/CvqnSeFuTG033UhHFlG95yeD1bY5GAz4=;
        b=Q2ElSA3VyhClvCKEt5ysBf45NznDlmzUmFV8GDbkSFHVdKdAPvdolxNol/f1n9YcF1
         2lllApbS4grVpkfrI+8qQlTv5YEfEjxNBKx25qNZlilJoq9FT6HsGi+aLtlyNq7kwRAc
         9IPOUfkn1GVAF1qWnvq8yNpCBnKqJQFzhcYFFDYs46koZXy3h3V8JtYNMzd+3mitWU72
         IPfO4JjeMujiqcsNnCEWz2RVf95XMrimQ63jgXN7bOoCtv6U5a85kwmacmA7oAFSZLGs
         nghWjXbcOiahUFtmEMksArwNUuFtADxefjU5vFQ2WhwXQZxw9z9G2uhy/6gSTFbAj+do
         5K0g==
X-Forwarded-Encrypted: i=1; AL+hErHeC7wzgYYJl+RXSVaGcfMIn66fRh3LT3YsSF3yXCcNUt287BvYgOOO3+RrAxPbUi3tc8pMNJbSkWwtuc9w@lists.infradead.org
X-Gm-Message-State: APuU4Z8iL9hN2t75+e/d+nIzOz6e78URU4UNgIMRMmJwXLgMSLirIBiM
	DKDgLQv07j+Mlpb73CZpp/c1RVm1kmsIcawTS8Ho1MFfeENDINe9aF/Mv6PieGW0P68=
X-Gm-Gg: AZFdTZcq0+ZsV1rxZcLpXTgdrbe6JfYXkcgJxADLx06vDoK5xXnQwprL7meyq5TM5Cp
	Y3VKosDG5tvbdgB5uXXVOvl03wIK1p6vGPmZhlPpN8IdArYotUKzjo9pmygTvQOyKzLKSddvOle
	evXzFb+dDkzDX30mDPlO2TjRGTjYfIWt7vFH5xFrBZbnfI3d8RAmvkoJsNjeIgmW1RFpSeRE8kv
	YLYCncgnAdVh7pyHxrMi1IUtOsbXO7zPtVEOSiDsKbDPOfjNyjqCWHmI2Cz+myBxPCOSO1KzOpq
	CF4OO7RptLyvhyRy6do2FTJP0x7hS0g/YwR+EkszJz7IUgmlOFmnN7enMSwaME2M/WBznptuALI
	qGHZ1m1sChzHY98uq9g+GfU9+L6e40ZWRMxf0OEt5pUe1iLhDAWyEePfPGCophF9OGtCKAfCsSH
	G/iKMRnOOn1CqQASIW2zEh78yBVL++Y9GRt342Se1YUKV/ByBDRzvRoq+tIYLAnqwuGvyio28Z0
	zoSdN3zMqVH9wqZWzGbR/XIf60vBY/IVj4DtiYKCn6zT2Vyb1mvKoGy125DaElHYRJ8HcqaXQ/f
	l/o/ytxZB8a1bC7kCWnydYHaLcDsq6H06EruBmy4hdMD2kwwhpZXMoetRiaAt7HVDdhv/W1nigB
	wvQVwKd3t
X-Received: by 2002:a05:600c:4fd3:b0:4bb:c0b7:6cb4 with SMTP id 5b1f17b1804b1-4bbeb8bd744mr21048075e9.11.1796372208214;
        Fri, 04 Dec 2026 00:16:48 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:493e:6a41:27d9:9f19? ([2a01:e0a:106d:1080:493e:6a41:27d9:9f19])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe008d0c8sm147433995e9.6.2026.12.04.00.16.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 00:16:47 -0800 (PST)
Message-ID: <41978f61-8ff2-4ad3-a7e6-8c029f8dc593@linaro.org>
Date: Fri, 4 Dec 2026 09:16:46 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH 2/2] arm64: dts: amlogic: meson-sm1-khadas-vim3l: Enable
 NPU
To: Daniel Drake <ddrake@baylibre.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Kevin Hilman <khilman@baylibre.com>,
 Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-amlogic@lists.infradead.org
References: <20261203-vim3l-npu-dts-v1-0-66070d7ff83e@baylibre.com>
 <20261203-vim3l-npu-dts-v1-2-66070d7ff83e@baylibre.com>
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
In-Reply-To: <20261203-vim3l-npu-dts-v1-2-66070d7ff83e@baylibre.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_001651_909773_E991C975 
X-CRM114-Status: GOOD (  11.43  )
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/3/26 23:02, Daniel Drake wrote:
> Enable the VIPPico v3 NPU of the S905D3 on the Khadas VIM3L.
> 
> Signed-off-by: Daniel Drake <ddrake@baylibre.com>
> ---
>   arch/arm64/boot/dts/amlogic/meson-sm1-khadas-vim3l.dts | 4 ++++
>   1 file changed, 4 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/amlogic/meson-sm1-khadas-vim3l.dts b/arch/arm64/boot/dts/amlogic/meson-sm1-khadas-vim3l.dts
> index 4e1e9a502666..fbf5136c5631 100644
> --- a/arch/arm64/boot/dts/amlogic/meson-sm1-khadas-vim3l.dts
> +++ b/arch/arm64/boot/dts/amlogic/meson-sm1-khadas-vim3l.dts
> @@ -97,3 +97,7 @@ &usb {
>   &sd_emmc_a {
>   	sd-uhs-sdr50;
>   };
> +
> +&npu {
> +	status = "okay";
> +};
> 

With the Fixes:
Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil

_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
