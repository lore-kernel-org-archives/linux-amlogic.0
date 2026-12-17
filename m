Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04937606A681
	for <linux-amlogic@archiver.kernel.org>; Thu, 17 Dec 2026 08:45:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=W3CgQZ36;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=xMhuD+0s
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:Reply-To:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:References:Cc:To:Subject:
	From:MIME-Version:Date:Message-ID:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=iPVDKRWg54AXsoKnWKj515dhSR33MiW+/rxoYeKSz7E=; b=W3CgQZ36GQAAyQw1chs1CeEerM
	1gpy7yGws0plATP74srxzYaVbcidX6Jjxn9H6cJf04r9kJ/Nxf8HKussyga/+TCODmR2ZrGDekPFI
	49cViJIZBSnCN6pwLwCU6KAUVrgLKCaxpmk7ZkijmoFYxbBYZ7nIpArwMmYgtN7V7jo+JcjxHWZx8
	XFdCMwuNB04NNJnI8VGLlaBeBCvLUJjijyHY6ZSYpiJltEAqA4YHUSM7NNbVArvNs0fpKQJfMt5Dh
	wYZ+EsqLr+BFLHuqVDfB2PRNcrFdnZqtiAObTN6Ht5ykUMlJVABBARzO7NXIUAhYG2lxkt1Dk6vBp
	5oSVk7KQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe76s-0000000G7AA-48Q9;
	Thu, 17 Dec 2026 08:45:12 +0000
Received: from mail-wr1-x430.google.com ([2a00:1450:4864:20::430])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe76p-0000000G77z-3M1a
	for linux-amlogic@lists.infradead.org;
	Thu, 17 Dec 2026 08:45:09 +0000
Received: by mail-wr1-x430.google.com with SMTP id ffacd0b85a97d-4a358881793so284198f8f.0
        for <linux-amlogic@lists.infradead.org>; Thu, 17 Dec 2026 00:45:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797497106; x=1798101906; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Jfx9H+NtehOoREvv0hneZPN9RL4N9/XeOWlI0nyWkWw=;
        b=xMhuD+0sz/UconYJzGd5sAj7MEqB9NFPmFGwhhSJ4/MNUydKWbFEYvV9miJZbVZtlF
         nffS9/n7fjcN77a+Of1MBpB1M9E8Gk8Qw94ECQlmRnsvidkUDRwOxNM1+uG3WCYHCHFu
         1ZPMH1YTbV+UKGrIEty1R46IBGncsOYFJoDgVfMcRam2oYjh5BqvgP+OgC1JPyWssmAf
         cL/bwT6bVMyo1tHcAKwWNag3Hs6N0YoCOh2Jk1iTMDtHJbHJmgfSk6JqalSnk8mtRHCP
         gRofiBbT0NfB2GHJz3peBP9uEp241zTQhhSjC8X5MeX7AdPpiw/FRYkiLzwGHeBiFt6Y
         NhNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797497106; x=1798101906;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Jfx9H+NtehOoREvv0hneZPN9RL4N9/XeOWlI0nyWkWw=;
        b=Td9sXYho8JjsVmdVDyjIisGeJd6aNtwnY8xyR1Gh00cncCJrKIXw8hUKnxUsn3QVjg
         2hnkWOb5BNTi9OFsuwFaY3X57kZZtexKCTTME7by3llQOK30bT58CF26NWTSQtjQGK8q
         r+TOvnCEeOqC+xuCdDIFbtHIO+m/Gsw95Xkp6x08ydYPfevyMzr3NHMy7uaWkBHXmRWs
         pbZ8fGvbc2TwGuobRLPtXhNI0SSWEPgoxDfh1edtE/pe9BzkImVwEyOJZGKPmRJoNHHf
         BJfYfxIDgcf8as+q5xx6Z05MrLPpx2ZHXoD4APz4fqKyphHftqUBf+sxupfjor0XTw9A
         8h4Q==
X-Forwarded-Encrypted: i=1; AL+hErGDoaqZCy2C3fqrMzlMzfJx2YbMz8Lupu55WtnbwWWWYxNeLXrZXgcsYGaYFFkIWIO712Ni2E0A/fJK6Kve@lists.infradead.org
X-Gm-Message-State: AB4q+uEZue0lI6Kt50V6ml6b/aoEDw32oz3sU1IM9Ql3Zf3GPBZr4HH1
	nIuOHX6Hipg8xov7184qVxehlkmXAtDj5PB+KFx3Ez8sVBuL2jEQzXWGbzG05U4ieJw=
X-Gm-Gg: AZFdTZe3D6E1UvvvXQkIm6DLmaPh7YCy+59kCPGEJLBiwfatGVxuD33qiBCy9LxgPOC
	VA1xTklb2WQ0NPxdJIshSrCVjcc48VcGl8sX2BscEZVl9oBCQFOAz+vN3L9coTMS890H0b/1XJF
	Q4QSpQnI0UQ425Q11jHzflZA0uWiTM8q65VZDMQJRu6eEM/Vc8a5YXh601cMpov/jpOKOampvw1
	5oG7vgMcSx7EzNX/Yq8xSqXUKhHmZtbToFt3DLdUy7Imo8yxh3DAtfl/FXT9Hkfsn7tlhQZN5mr
	fRnLqq4JbG2C4pMVJMdjLC7293u5/tjburA152TCcsft2Jaqq1cLIr1MJqosfhNwuvTikVaO/Mx
	yxQqpvNSu8D9RnyB0gQLmWkmJ8HomZ9HqNjZsir9LcT2qO8XLHEn4LOnomuVGn4XYmSveZS4aUy
	a0i3FLoNAkj/GDGPtLaHOT3Z3+7u0qv9hYNENpgc9xOb3X8J5Muf9bP7gXp2CxLjmawnBU7tC3r
	mRXGeRG80SkxhtrrXYfcK3nErjHo67Q7ru44heI4iapBbCC19x6/aimFbsGCdL2/j1fHiARdHf2
	GuVgPUjXvB8ckNJW6SWCTstHLICMUl9oxKgVQ4kdwx36GCn0yNQ7CAplegO3je4PzuPzzizewWO
	vSnEwaHgujF6fbX/IPQj5m1UnMmFlQw==
X-Received: by 2002:a05:600c:3492:b0:4bc:309d:86a8 with SMTP id 5b1f17b1804b1-4bd9e0bbaeemr16111525e9.9.1797497105580;
        Thu, 17 Dec 2026 00:45:05 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:67fa:886d:f506:99b3? ([2a01:e0a:106d:1080:67fa:886d:f506:99b3])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd999a7eb4sm36624995e9.1.2026.12.17.00.45.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 00:45:05 -0800 (PST)
Message-ID: <a9132908-7f14-4263-bcbb-34e56acf7e45@linaro.org>
Date: Thu, 17 Dec 2026 09:45:04 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH v9 4/4] arm64: dts: amlogic: t7: khadas-vim4: enable the
 ethernet port
To: Lucas Tanure <tanure@linux.com>, xianwei.zhao@amlogic.com,
 Andrew Lunn <andrew+netdev@lunn.ch>, davem@davemloft.net,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Kevin Hilman <khilman@baylibre.com>,
 Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
 Maxime Chevallier <maxime.chevallier@bootlin.com>,
 Maxime Coquelin <mcoquelin.stm32@gmail.com>,
 Alexandre Torgue <alexandre.torgue@foss.st.com>
Cc: Igor Velkov <iav@iav.lv>, netdev@vger.kernel.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-amlogic@lists.infradead.org, linux-kernel@vger.kernel.org
References: <20261128071610.27855-1-tanure@linux.com>
 <20261128071610.27855-5-tanure@linux.com>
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
In-Reply-To: <20261128071610.27855-5-tanure@linux.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_004507_880608_384EDFF4 
X-CRM114-Status: GOOD (  15.96  )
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/28/26 08:16, Lucas Tanure wrote:
> The board carries a Realtek RTL8211F gigabit PHY on the external
> management bus, connected to the MAC over RGMII. Its address pins
> strap it to 1; it also answers on 0, the RTL8211F broadcast address,
> so the vendor tree lists 0.
> 
> Enable the controller and the management bus multiplexer, hand the
> controller the ethernet pins and point it at the PHY. RGMII needs a
> delay on each of its two clocks. The board traces add none, so the PHY
> adds both, which is what rgmii-id asks of it.
> 
> The PHY interrupt is on GPIOH_6, so link changes are reported, not
> polled. The reset is an RC network on the board, not a SoC pin: no
> reset line.
> 
> Signed-off-by: Lucas Tanure <tanure@linux.com>
> ---
>   .../amlogic/amlogic-t7-a311d2-khadas-vim4.dts | 23 +++++++++++++++++++
>   1 file changed, 23 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts b/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
> index 0fa83362b417..7b86ab2579aa 100644
> --- a/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
> +++ b/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
> @@ -14,6 +14,7 @@
>   	compatible = "khadas,vim4", "amlogic,a311d2", "amlogic,t7";
>   
>   	aliases {
> +		ethernet0 = &ethmac;
>   		serial0 = &uart_a;
>   		mmc0 = &sd_emmc_c;
>   		mmc1 = &sd_emmc_b;
> @@ -256,6 +257,28 @@
>   	};
>   };
>   
> +&ethmac {
> +	status = "okay";
> +	pinctrl-0 = <&eth_pins>, <&eth_rgmii_pins>;
> +	pinctrl-names = "default";
> +	phy-mode = "rgmii-id";
> +	phy-handle = <&external_phy>;
> +};
> +
> +&eth_phy {
> +	status = "okay";
> +};
> +
> +&ext_mdio {
> +	external_phy: ethernet-phy@1 {
> +		/* Realtek RTL8211FD-CG */
> +		reg = <1>;
> +
> +		interrupt-parent = <&gpio_intc>;
> +		interrupts = <GPIOH_6 IRQ_TYPE_LEVEL_LOW>;
> +	};
> +};
> +
>   &i2c_m_ao_a {
>   	status = "okay";
>   	pinctrl-0 = <&i2c0_ao_d_pins>;

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil

_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
