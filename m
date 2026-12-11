Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1896C606A31A
	for <linux-amlogic@archiver.kernel.org>; Fri, 11 Dec 2026 08:18:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Z2G0UTI3;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=gfRKbOpC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=dI2vyeivdy5gN9+/zZTzKHvbfq1PdSYreR2cAoyobfw=; b=Z2G0UTI3jYOoVx1wHfSvwMBOTj
	eLagkLn5hw/KibQuK8sEtcxwiiSnd1weAPXJBhqOdniUCkxPkulyV+cmRPWzPo50QYC8lfxzvVWhu
	rHOyFKeDEbuvcaz94SZQSrR65fY1nXTZyNOibsxaVgKvwLvi7gtfRVWFSV3kdmMGd4UTfeUEz2WId
	yU0d6AaBUOVcK6LpqWLkNj+sXqYU5gEnKOIyk4XYV3Z2EnQ0Wk/Aiz7jQET0BGoQXPlsqVdS/7CgE
	/m3cZ/yTwVsLDP1zMWTdij4pD/56spx0k8Yusg/FvMlCzOtdmlgbSelg2B9EawRgWHDl1jm7WEwxN
	JDbfJmNw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbvpu-000000002Jr-08z6;
	Fri, 11 Dec 2026 08:18:38 +0000
Received: from mail-wm1-x331.google.com ([2a00:1450:4864:20::331])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbvpq-000000002JV-2YrK
	for linux-amlogic@lists.infradead.org;
	Fri, 11 Dec 2026 08:18:36 +0000
Received: by mail-wm1-x331.google.com with SMTP id 5b1f17b1804b1-4bc2532ec42so5280285e9.1
        for <linux-amlogic@lists.infradead.org>; Fri, 11 Dec 2026 00:18:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796977113; x=1797581913; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=acJ5zfEsc3ug0gI/Y6Vo+NhJD0GUxXepH0hoacZxvqw=;
        b=gfRKbOpCDbmj5LPZLbG9k8AIT2AnQfDH+vXxaT1vsXq6m5223PIP2IM8QrbQHkZSHY
         FfS79tSW1LN72s9wc3lzUDbORmCPTOalwn8dTcsyN3P3/5lYooB3eW7F+pm2NiUks4yQ
         rwFkqf64rokEHaq6wejf0gYvhdy7/F8DuS0phPTAft0XwjokTLNFD0GQ+pia508di3Kc
         7mI8rEgkSmvym56H9zUIrUQMsV84HI+Zn+GZ0TxScU+7/IeitX5/LHc7BLQjbfYu8QNT
         NJ6U6kP2Yy9agj++hrEozohvtnEE8V87BbyIyzitcTn5pBBjaTAhXnOPlA1Om0nHQltu
         BOFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796977113; x=1797581913;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=acJ5zfEsc3ug0gI/Y6Vo+NhJD0GUxXepH0hoacZxvqw=;
        b=LGSEBaL16IO0NRqD3Nn55uOk214EQUs9W7hccUX+UquEGbOpEmABwFVep4YsCTy9py
         PiugLKCYF/VyDT/lBOC+/eiMSVp8r6c2zh5Ki9sspXCbCYx1C7KSh+GQjNVjd2m39Tje
         LtYDQ8yzeStaUSjO09mGyAa/pD6FXC/FGqh6ipC+T7ua+V2xPFUXlzlTyYv+3ZBK4WDt
         y9KTKfDC1guFxXg6je2V193pT86sa2xH+PRMtIsg+I7QEEfAi+ooZfrB+ivJiC2b5rSf
         V3pC8oW2L0lw1PORMsnkUSZZCkK0RB0VEQmbHb+Gz6KYZIrOxQXVVTUJdP63hW1dplPs
         Qpvg==
X-Gm-Message-State: APuU4Z+fM0FPUc3dmhg4tZBN/Jk4GpQjtCWLsSyKdUUiEOF+4dbjPw4c
	ns+y5j60vVBepgUCgxx+GUshDvWHqUuTD14zqy7z8twUgzum3kF6EX/iyOJtrPXBS3kNpWipfBF
	jOkGn2VE=
X-Gm-Gg: AZFdTZerOYrl07HkZ7tH+qfLB/WWEuJc2I1tldmwjjCBXhYXMlsvJu3Qt0aVHfMhio2
	ZD8Z+5Tp3Ggsg2NMPO4fp8R5KVYiHUNxz5zpzKwxrapSnioDU2oNKzETII7hccQyXNYYY4jjlAo
	T3n9BEUIibSTLhdFaAnPKXf5pXeBbjg6aiyKpFVt16/AJapfykzXDtlmE9bloWfS+267GHwAmaN
	EVBlDFEYI0XLIbtwt8efgwCyhh9V1rs0XaK8Oeu1znZpvtfwnU9loy+WdX5xkDmuLW+tkl8lmbf
	H6094BSMd2BiLkSr+RN6MIRQnm8NLVGGBTr9VDASwDKptBI+mMcdzkLJHxNBMCkQQjFEbgfO5V0
	1ZW8G00q9ew8heq2jyVX/13978hwOUoaLQJ6tsMldLVSYzbjQJXbQVQ+qQFQEyk+A+PAG/r8Hv3
	E+pnslYLymF3CjGrnBHpsmib5NL5Io1tfvf0WJ1+kdsFftzdZ+Vbqk82bQuxwcAC5aKedoChdnx
	7yBe5MlAftwB9N95JRXmsnz//8c9eS1uxapzBEK0vqCUoz4zXit96J7EfyenlQIw9Vvhe+ZTYJd
	6CgLM+85ZO7Cc/7DbD0iSHZIIbDYb6UHQpdEDZNvniDvyMtwonvkVsudn+Yw7Q7tUB0Exx5Q1/7
	3wO6hSKifyo1NJRxcwtnw23gpz3ZA9/7SypR6C0fXd/phSPuGJqZ5ayAYew==
X-Received: by 2002:a05:600c:8b0e:b0:4bc:2bf9:ed2c with SMTP id 5b1f17b1804b1-4bc2bf9eeb5mr13237765e9.4.1796977112643;
        Fri, 11 Dec 2026 00:18:32 -0800 (PST)
Received: from macbook.tail959722.ts.net (host-95-246-144-141.retail.telecomitalia.it. [95.246.144.141])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a774a88sm35286815e9.5.2026.12.11.00.18.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 00:18:32 -0800 (PST)
Date: Fri, 11 Dec 2026 09:18:31 +0100
From: Carlo Caione <ccaione@baylibre.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-amlogic@lists.infradead.org, devicetree@vger.kernel.org, 
	robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
Subject: Re: [PATCH v3 4/4] arm64: dts: amlogic: s7: use the real UART B pclk
Message-ID: <axuxwt35ZKRKJM_R@macbook.tail959722.ts.net>
References: <20261211-upstream-s7-clk-dt-v3-0-3ec9796b557b@baylibre.com>
 <20261211-upstream-s7-clk-dt-v3-4-3ec9796b557b@baylibre.com>
 <sashiko-outbox-262834@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-262834@kernel.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_001834_688995_425407A8 
X-CRM114-Status: GOOD (  11.96  )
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
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-amlogic" <linux-amlogic-bounces@lists.infradead.org>
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026 at 08:01:32 +0100, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] arm64: dts: amlogic: s7: split uart_b pclk update breaks
>   bisectability
> --
> 
> commit 3cfb46a062e33ea06ba24375b62bcbf0141fcbf4
> Author: Carlo Caione <ccaione@baylibre.com>
> 
> arm64: dts: amlogic: s7: use the real UART B pclk
> 
> This commit updates the uart_b node in the Amlogic S7 devicetree to use
> CLKID_SYS_UART_B from clkc_periphs as its pclk instead of the xtal
> placeholder.
> 
> > diff --git a/arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi b/arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi
> > index d692b77acd325..80ab60c0eca11 100644
> > --- a/arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi
> > +++ b/arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi
> 
> [ ... ]
> 
> > @@ -217,7 +218,7 @@ uart_b: serial@7a000 {
> >  					     "amlogic,meson-s4-uart";
> >  				reg = <0x0 0x7a000 0x0 0x18>;
> >  				interrupts = <GIC_SPI 169 IRQ_TYPE_EDGE_RISING>;
> > -				clocks = <&xtal>, <&xtal>, <&xtal>;
> > +				clocks = <&xtal>, <&clkc_periphs CLKID_SYS_UART_B>, <&xtal>;
> >  				clock-names = "xtal", "pclk", "baud";
> >  				status = "disabled";
> >  			};
> 
> [Severity: Medium]
> Does splitting this update from commit "arm64: dts: amlogic: s7: add the
> peripherals clock controller" break bisectability on S7 boards?

It does not.

--
Carlo Caione

_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
