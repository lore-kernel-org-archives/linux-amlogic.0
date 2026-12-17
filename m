Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89DDC606A684
	for <linux-amlogic@archiver.kernel.org>; Thu, 17 Dec 2026 08:45:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MGjHlewz;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=M2Xriktk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:Reply-To:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:References:Cc:To:Subject:
	From:MIME-Version:Date:Message-ID:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=nO/WdpRWR6Vomnpwguo89ARGrlJsPotNT5Esj89kDao=; b=MGjHlewzTwf/uB97826MB5q5hz
	IjW46hvh8nHtrZx4ROX5f6Q/rHPM7Az2QRkp4O6l0xOA7qYoh9J0J9uP1bKviSpChpoDpJ/ysm+qK
	xz+12Mb2QSHMcBeNzLdhzYFEqAyOnWYs6NeAz979xc1ctEzYEydlS/1wryRS2wQLxLgtTEopTp1HC
	muenHT/yX+TkOtVW7AtCXgaNarVFk2Vp0XDGkgOjoGmPMxnOSdeBFH69es/5kDd7TCEeMk0kVZt4X
	N5wXZfR3UgNKgF4ADBwc7iB9uVX8bo3DosXAO6uSsYdIW7M1f5oI6Dgfo7aZkU51jQ4SlGAfjOB9y
	JKKq9Haw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe76g-0000000G75L-3HM0;
	Thu, 17 Dec 2026 08:44:58 +0000
Received: from mail-wm1-x336.google.com ([2a00:1450:4864:20::336])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe76e-0000000G74Y-1rqh
	for linux-amlogic@lists.infradead.org;
	Thu, 17 Dec 2026 08:44:57 +0000
Received: by mail-wm1-x336.google.com with SMTP id 5b1f17b1804b1-4bd8159a322so3069585e9.1
        for <linux-amlogic@lists.infradead.org>; Thu, 17 Dec 2026 00:44:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797497094; x=1798101894; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2Urb+1/SIlQu7MKIUPcvAVFw3XiaYSob5Vq6ABUEo2k=;
        b=M2Xriktk12zleyphctKP4IuAFB0rnuzvLTvKdzb1Z37JCqFwh8zMjTp0UyNqqtbMfM
         Th6yjllpEtfELdCXx2u1DMqaIHd9VlXoPED8Lrvpn6CocDIK79UjLOC64opCz1ykTyuC
         xFzs9bzP+wVz5sdMmZFZx+JAmscCYrrdJKSXc0XCYdl5tMRLFrw/AwJsir3fJsyb+gxQ
         xPyjAplH78hiEEpAKXd58cmCNM0QsLTuY/XoC0KcmxxQMns1blpDcEdt1Pp7MRlpLZln
         +kIGpqx7Hj0NDGloGUTyCNtskyf/qOxXXlqSmBM6i7BLAj44YdtLfOdLXUM6w8lrI9n6
         wB+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797497094; x=1798101894;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2Urb+1/SIlQu7MKIUPcvAVFw3XiaYSob5Vq6ABUEo2k=;
        b=z6G8ud0+qmnXqjx8USktSjApkW/lgu72cvKSJl6ICI+QUHdOS4mdQKeY6w9wVx57eP
         Y65rmBFzhrUScQKS3qj/PcITdcvf0XaOfn+cSSimhL67btPAm/iTIVK3atn8WKzIlRTE
         m6fPJhGOrAqqkn1r7ev1m0Kd5SAjfSeyQQE0CLjQbS2xFpzQMZTKs+9tT2IZhCQNAyAt
         4aOqcOow9TrZzzQigNr0o/V/C14SiQM1zjogh6kTGQNEGU+ghsI9na1tNRaWTrbuqX9w
         uGNbEE8GXI5hzX66xND3lZCi1mmA6vyiTdHZ/sBA3fvpU0/jFEjWOpcieasUC3cea2Mg
         jPZQ==
X-Forwarded-Encrypted: i=1; AL+hErEtV9i/WIXscztEXh++yc/P/rrSLg+uTECdwNR9FxNRp8HpWpdsOgHTvzaINOvv8sFF+QG0oZEHDtbIOVX4@lists.infradead.org
X-Gm-Message-State: AB4q+uG6LkazPM7PUS9c0qnK9akuy2Z0sk3WycKs5nfyZ67f3SddT23M
	wLVnNTuMNk12R79lDD5VY4ZhTtKgmBMlBy7gR37LpeK9dndVsA0eqCR4Q2Eu3YJAW7E=
X-Gm-Gg: AZFdTZd4rIKI2BZYqPRfZOLeus1yzDY6lWEc3PeXFpDIZ19G5oqf35QBwjmpLZQHuf8
	Fs3iU3VVgoDZE6PjPC/fxbODsplsyYWKe6MK2SwKW1fcd3xrME50W/jY73ufpjT4iOr9TKM4TVQ
	bS9LzXieIGMkDylvWUKK+VYMAVXQrjGlJfQoKxhIG2vU/jXhJuAudOxnfcVP3neeLKiboOukQUI
	d5yjWWHlgBwRXk5eKey8wQhWRZX+3fV7RBUlPo0YUOCV1gQvL1PZyAl+Sh0TSguuB9S5AJNORfX
	h4I8R/LFcGjv2jk2tdC+Tp6R9T/y84lN/XZmeKhSkEl9uHE3JXypvJbQ33n+2avU7V1yFaeQzeK
	DQli99qcQQXFbb3LPU6w/37+DSgiyBZfUqeYeyEQE9Iu2LEzhb6Dc7Ywvao/TAaJ5zgr5Q8Lc92
	ZAkKQSc+UguyzeI+pv7kHSLfzZpwP9ersDkc3U+r1NtffdXwDdobBDZB5iT+U5c05ByH/sZ6bgN
	emXlkxpHan5Aq6hejFXtPKLjlxhkR0KRNkKjVTJe2pje5ugcSyG3UBnOEP/V88HbOo1FwyI6qtB
	OB/xgZofflNy8aFKzfGjpwuHXRdADavnKKsn+bMjompuiDJz+GJbGPNQ2MkiE9ywhBQQYUECQCJ
	YYoty9gUqAWHT0v+GKNJuGnShAZ7FLHMTzLRyEEpEBQKnry0PqvY=
X-Received: by 2002:a05:600c:1d07:b0:4bb:6c71:b269 with SMTP id 5b1f17b1804b1-4bd9e0dc30emr18955255e9.28.1797497094436;
        Thu, 17 Dec 2026 00:44:54 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:67fa:886d:f506:99b3? ([2a01:e0a:106d:1080:67fa:886d:f506:99b3])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm285333405e9.15.2026.12.17.00.44.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 00:44:54 -0800 (PST)
Message-ID: <3eead2a3-eeb3-4667-9acf-7bba42683fa1@linaro.org>
Date: Thu, 17 Dec 2026 09:44:53 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH v9 3/4] arm64: dts: amlogic: t7: add the ethernet
 controller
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
 <20261128071610.27855-4-tanure@linux.com>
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
In-Reply-To: <20261128071610.27855-4-tanure@linux.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_004456_541160_3C281AE0 
X-CRM114-Status: GOOD (  15.83  )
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
> The SoC has a Synopsys gigabit MAC, glue registers for the interface
> type and clock timing, and a multiplexer that points the management bus
> at the on-chip 100M PHY or the external pins. None of it was described.
> 
> The controller reaches memory through a pipeline stage with a gate
> nothing else claims, so it is switched off as unused. The
> glue registers share a clock with the multiplexer, which probes after
> the controller has programmed them: unless the controller holds that
> clock, the writes are lost and the port keeps the
> bootloader's delays.
> 
> The multiplexer and the on-chip PHY bus start disabled: a board enables
> the multiplexer with the controller, and the on-chip bus only when it
> uses that PHY.
> 
> Signed-off-by: Lucas Tanure <tanure@linux.com>
> ---
>   arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi | 58 +++++++++++++++++++++
>   1 file changed, 58 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
> index 7bd53ec16607..eb7f46c98b0b 100644
> --- a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
> +++ b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
> @@ -250,6 +250,31 @@
>   			interrupts = <GIC_PPI 9 (GIC_CPU_MASK_SIMPLE(8) | IRQ_TYPE_LEVEL_HIGH)>;
>   		};
>   
> +		ethmac: ethernet@fdc00000 {
> +			compatible = "amlogic,t7-dwmac", "snps,dwmac-5.10a";
> +			reg = <0x0 0xfdc00000 0x0 0x10000>,
> +			      <0x0 0xfe024000 0x0 0x8>;
> +			interrupts = <GIC_SPI 74 IRQ_TYPE_LEVEL_HIGH>;
> +			interrupt-names = "macirq";
> +			clocks = <&clkc_periphs CLKID_SYS_ETH>,
> +				 <&scmi_clk CLKID_FCLK_DIV2>,
> +				 <&mpll CLKID_MPLL2>,
> +				 <&clkc_periphs CLKID_SYS_AMPIPE_ETH>,
> +				 <&clkc_periphs CLKID_SYS_ETHPHY>;
> +			clock-names = "stmmaceth", "clkin0", "clkin1", "pipeline",
> +				      "pclk";
> +			power-domains = <&pwrc PWRC_T7_ETH_ID>;
> +			rx-fifo-depth = <4096>;
> +			tx-fifo-depth = <2048>;
> +			status = "disabled";
> +
> +			mdio0: mdio {
> +				compatible = "snps,dwmac-mdio";
> +				#address-cells = <1>;
> +				#size-cells = <0>;
> +			};
> +		};
> +
>   		apb4: bus@fe000000 {
>   			compatible = "simple-bus";
>   			reg = <0x0 0xfe000000 0x0 0x480000>;
> @@ -645,6 +670,39 @@
>   					<10 11 12 13 14 15 16 17 18 19 20 21>;
>   			};
>   
> +			eth_phy: mdio-multiplexer@28000 {
> +				compatible = "amlogic,t7-mdio-mux", "amlogic,g12a-mdio-mux";
> +				reg = <0x0 0x28000 0x0 0xa4>;
> +				clocks = <&clkc_periphs CLKID_SYS_ETHPHY>,
> +					 <&xtal>,
> +					 <&scmi_clk CLKID_FCLK_50M>;
> +				clock-names = "pclk", "clkin0", "clkin1";
> +				mdio-parent-bus = <&mdio0>;
> +				#address-cells = <1>;
> +				#size-cells = <0>;
> +				status = "disabled";
> +
> +				ext_mdio: mdio@0 {
> +					reg = <0>;
> +					#address-cells = <1>;
> +					#size-cells = <0>;
> +				};
> +
> +				int_mdio: mdio@1 {
> +					reg = <1>;
> +					#address-cells = <1>;
> +					#size-cells = <0>;
> +					status = "disabled";
> +
> +					internal_ephy: ethernet-phy@8 {
> +						compatible = "ethernet-phy-id0180.3301",
> +							     "ethernet-phy-ieee802.3-c22";
> +						interrupts = <GIC_SPI 340 IRQ_TYPE_LEVEL_HIGH>;
> +						reg = <8>;
> +					};
> +				};
> +			};
> +
>   			uart_a: serial@78000 {
>   				compatible = "amlogic,t7-uart", "amlogic,meson-s4-uart";
>   				reg = <0x0 0x78000 0x0 0x18>;

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil

_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
