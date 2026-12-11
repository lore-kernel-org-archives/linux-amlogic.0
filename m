Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CFE8606A31A
	for <linux-amlogic@archiver.kernel.org>; Fri, 11 Dec 2026 08:06:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ThUWXlVW;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=LdfMmBE6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:Reply-To:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:References:Cc:To:Subject:
	From:MIME-Version:Date:Message-ID:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=inAGKsNQYI6rUBvMxU3nxuToaj/1DeEqach4j9P0fjk=; b=ThUWXlVWVEP3PWrnBGSDfbQuUv
	u7yc13boXZj3duzXRtumHQOVH474H+fJ6NtSEhELYEbRsmdjqfKQDazLerlwkxT0yayhamOGBUkFj
	WfSzmQuNeUoSKr0BydCpYVSH7fcIPTwJV3D2bHKbyDtPVLaO+o2JbQx8lCXCoNPBsb5VvJswOzDar
	OdRQVAlxlEAlABsu+HBb0OlAT15MfQCuBYFGRleR07OXZxgvdZ2hXfCQkkA7H+3z3TU+JHyRkOSYA
	YNxN33JGL4S5D8tNDjtd9e3tWB40P4ovkDwWuclHwm46mn3lVx8+aXwxY7+hyvvTijQ88Hh84xryj
	Y/K7kWAw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbveA-000000001VH-0TLB;
	Fri, 11 Dec 2026 08:06:30 +0000
Received: from mail-ej1-x632.google.com ([2a00:1450:4864:20::632])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbve6-000000001UM-2FNL
	for linux-amlogic@lists.infradead.org;
	Fri, 11 Dec 2026 08:06:28 +0000
Received: by mail-ej1-x632.google.com with SMTP id a640c23a62f3a-c52748f6330so94287166b.1
        for <linux-amlogic@lists.infradead.org>; Fri, 11 Dec 2026 00:06:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796976384; x=1797581184; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Iv/LHzlsYgXmrBLFkG7r0Zp/nnhL1ZwjwHm14lOYMx4=;
        b=LdfMmBE6FQYeQdlti5MZinAm+L4rAu6YOHdTTenJRSe3OcwsTsVSiPKm+F3bf+st7w
         UPIDJiCTYyzcPtdry9C5wvoW2bZCqj2LLvek/TNwL4tL1CxXZbCxjMfs6ENePS24imvw
         8YfNtUnYFA08uU72R2jqH8zmr8/GPtes+0I56PYLBZxlJM6tU/bF6xsVtElbped/sAo7
         +GLezxmyHommPtoVW1HnTxIx0mchfzNM79QB3vEgegGyMITyOEBV5aEm2cUrXa9YhHke
         DbPFA/pWi/glak00n04DZYrJYxJKRXHUA1jyzzkG2Vz5ZRaWnS2fNucgEdlDu/alh1Mn
         fSZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796976384; x=1797581184;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Iv/LHzlsYgXmrBLFkG7r0Zp/nnhL1ZwjwHm14lOYMx4=;
        b=rvfMdjbytCHswKm1yX5seqDvd14dbJRxH41mm3jcasiG6D3vSs5zScyja/ihiz3HBW
         z4QUHC9InHfDFd1OSncyfpJDYpVf37Ir4T3hFJqWMiUQc9SWQ17VTIWqL7fOu6VxIq0x
         R2v59yGiUTgqzPaqX+jqicCDhRe0sBLvbCrOhTdNjpLcNKIjVc1cmErRwtCXfK1XtLaZ
         UqdgXJ8+khwXGFWRqBhISYYLkXIWnDaNMGLvFApBj9tKY+Voe1s70B6dFoYpL0tYnImJ
         WPh93zMf3P0gGpdSKWaBOXtFxDGC+qvjHglNr1NjvskyA1iciy7YZfvbFEIWCJXVDS3z
         t7gQ==
X-Forwarded-Encrypted: i=1; AL+hErG86gCC68UC+FGOkOPcgOr42YcTubNb2oyfx335TpJ6wJQ0Lw91YOqkwFVFwtTK7pPqK4G9fJcukiLJjQyM@lists.infradead.org
X-Gm-Message-State: APuU4Z93hILzBMW6UTJybitXpphV/ykaX+9XUbZILo/QKmizaWTm9saP
	14teu44yD3pKTlTY6dVq5ejFqgPqPWzjDUgLFDwIhBUsyVsfemD/DhQp5YGPew2BSgw=
X-Gm-Gg: AZFdTZebx2U/ZRSeOIHRr70x8CytIlVKGk4TqumFU4Q8vhAGZjEr84XZUM209FB0fpr
	RXMPn6t/090e3ghdpjuoCTYlsaDmP+IAx/O3nhh0eShRkVZDAprdjy8ySkj/IiLCp5HssF5hwTh
	wT1zt3kJYjpMN/dLSUiEjk73Ad4Vq0NGxnPp2gYcqi2jkxNTZBTiSKbVnME9GCucdxbsbjg5Z4W
	RV7qKzOy0jJ2s3c2s0ZClYrxFjGZ/ifB8b2AsdMW6+QhyisXie/AKx5B3br0H4C4lDBankwaSi4
	FR2s3zR1vRB49qRR9YgcEppPSDKz5PW7Ii9NoULCUgGUJiveu9SsUB4T2cAMElfAp+7XD4mbdlU
	jLSdghAF7QMXSi6pMi1GFJks29DLMJG04p2r3Erp/x1qDRnUxoQAI1P/uOyvn3D9VKvZA6WCgt0
	VWtfKt02ib0onKiPlKHanRO0rSC1yoMpwlG+k1vN7x/MJ6/fAIhiB05n35nLeTQq/tfUH7QM2tF
	KKIHxRaKoLxJVt1LfA8LpNIntF9Z2Wa7CS+Rr80zRW8EdQT1NSv5nuVWCm6bTfuCggk8i2EtvQm
	KrpmZ9NnjVOmQUQT2LdIaSpsg5+0bO0d43MtYwihpaGJ7RKu+5yyzhIOmCUxtBE3sWASzjdJhLf
	oWK2dqzch/3lrWwG1LHqdSKmzqQH99d6LBKOzUTkyWKwxiDT3OQ==
X-Received: by 2002:a17:907:72d1:b0:c55:6402:4565 with SMTP id a640c23a62f3a-c55d153be4dmr103984766b.42.1796976384310;
        Fri, 11 Dec 2026 00:06:24 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:4f13:b985:acb:4d4c? ([2a01:e0a:106d:1080:4f13:b985:acb:4d4c])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e342af751bsm3892444f8f.50.2026.12.11.00.06.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 00:06:23 -0800 (PST)
Message-ID: <fbd71f9b-6637-4c7f-a768-5bd38668f5fe@linaro.org>
Date: Fri, 11 Dec 2026 09:06:23 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH] arm64: dts: amlogic: meson-libretech-cottonwood: Fix
 GL3510 USB hub nodes
To: Chen-Yu Tsai <wenst@chromium.org>, Kevin Hilman <khilman@baylibre.com>,
 Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-amlogic@lists.infradead.org
References: <20261211073849.1659289-1-wenst@chromium.org>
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
In-Reply-To: <20261211073849.1659289-1-wenst@chromium.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_000626_594468_93D66CBC 
X-CRM114-Status: GOOD (  21.42  )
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
X-Spam-Status: No, score=-16.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/11/26 08:38, Chen-Yu Tsai wrote:
> The Libre Computer Cottonwood boards (AML-A311D-CC Alta and
> AML-S905D3-CC Solitude) use a Genesys Logic GL3510 dual-speed USB 3.1
> Gen 1 hub connected to the Amlogic G12B/SM1 DWC3 host controller's
> USB 2.0 host port (USBHOST_A, usb2-phy0) and USB 3.0 port (usb3-phy0).
> 
> Under an xHCI host controller, USB device child nodes are indexed by
> the controller's hardware port numbers (1..MaxPorts per the xHCI
> specification), rather than the logical port numbers of the separate
> USB 2.0 and USB 3.0 root hubs. On Amlogic G12B/SM1, the Synopsys DWC3
> xHCI controller exposes two USB 2.0 root hub ports (raw ports 1 and 2,
> with port 2 being the OTG port) followed by one USB 3.0 root hub port
> (raw port 3).
> 
> Currently meson-libretech-cottonwood.dtsi only defines a single hub@1
> node with compatible = "usb5e3,626" (the GL3510 USB 3.0 hub PID) and no
> peer-hub property, placing the USB 3.0 compatible on USB 2.0 port 1
> instead of the USB 2.0 compatible ("usb5e3,610") and omitting the USB
> 3.0 peer node on port 3. As a result, the USB 2.0 hub (05e3:0610) on
> raw port 1 matched the "usb5e3,626" node while the USB 3.0 hub
> (05e3:0626) on raw port 3 had no device tree node or peer-hub linkage,
> though power and reset still worked because both compatibles share the
> same onboard_usb_dev configuration.
> 
> Split the hub description into paired hub_2_0 (hub@1, "usb5e3,610") and
> hub_3_0 (hub@3, "usb5e3,626") nodes linked via peer-hub, with the
> shared reset-gpios and vdd-supply described on both peers.
> 
> Verified on Libre Computer AML-S905D3-CC (Solitude) hardware via xHCI
> debugfs registers: HCSPARAMS1 = 0x03000140 (3 ports), USB 2.0
> EXTCAP_PORTINFO = 0x00180201 (offset 1, count 2), USB 3.0
> EXTCAP_PORTINFO = 0x00000103 (offset 3, count 1), with the GL3510 hubs
> active on port01 (High-Speed) and port03 (SuperSpeed).
> 
> This issue was flagged during an audit of USB device tree nodes by an
> AI coding agent (Antigravity). The patch and commit message were drafted
> by the agent and verified against the schematic and Solitude hardware.
> 
> Fixes: a702d4f01678 ("arm64: dts: amlogic: add libretech cottonwood support")
> Signed-off-by: Chen-Yu Tsai <wenst@chromium.org>
> ---
> 
> I got to use the Solitude board I got at Embedded Recipes this year.
> ---
>   .../dts/amlogic/meson-libretech-cottonwood.dtsi     | 13 +++++++++++--
>   1 file changed, 11 insertions(+), 2 deletions(-)
> 
> diff --git a/arch/arm64/boot/dts/amlogic/meson-libretech-cottonwood.dtsi b/arch/arm64/boot/dts/amlogic/meson-libretech-cottonwood.dtsi
> index cb8b0f98beb4..9af32d58862c 100644
> --- a/arch/arm64/boot/dts/amlogic/meson-libretech-cottonwood.dtsi
> +++ b/arch/arm64/boot/dts/amlogic/meson-libretech-cottonwood.dtsi
> @@ -369,9 +369,18 @@ &dwc3 {
>   	#address-cells = <1>;
>   	#size-cells = <0>;
>   
> -	hub: hub@1 {
> -		compatible = "usb5e3,626";
> +	hub_2_0: hub@1 {
> +		compatible = "usb5e3,610";
>   		reg = <1>;
> +		peer-hub = <&hub_3_0>;
> +		reset-gpios = <&gpio GPIOC_7 (GPIO_ACTIVE_LOW | GPIO_OPEN_DRAIN)>;
> +		vdd-supply = <&vcc_5v>;
> +	};
> +
> +	hub_3_0: hub@3 {
> +		compatible = "usb5e3,626";
> +		reg = <3>;
> +		peer-hub = <&hub_2_0>;
>   		reset-gpios = <&gpio GPIOC_7 (GPIO_ACTIVE_LOW | GPIO_OPEN_DRAIN)>;
>   		vdd-supply = <&vcc_5v>;
>   	};

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil

_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
