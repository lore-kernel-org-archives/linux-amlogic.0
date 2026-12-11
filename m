Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 778A2606A31A
	for <linux-amlogic@archiver.kernel.org>; Fri, 11 Dec 2026 08:19:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=g8QCjvTJ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=HXPsXYXa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Gc2hddet2mdkFViZUjskQTZv/5VPerE/ltAHnUgDBec=; b=g8QCjvTJrsTwnfkKWP89H4Upf6
	O59yVWxlMFR/lyQiUrhbdmLJ/6l2YVuJXC+haOWDOBAoPb+SdB0veapRvhih1LuuMkMGFUeenO81Z
	53KdlppyTuxgIhnv9FOQPnFRyT/dMFb+PihlWENQ3lDHX+lClHJJYHgwYRD9LcfCyIGrV7HcOwIRV
	ml85w1r/cq5md4GDBXJI4A2ovMIJJnEN9rH2r78FB0bpn+XR4zw5VuvcSshJRrNCkCIIVSuWGGg/b
	QZdHdMMDySMkQZUc/5zw8DiBr6q8GEYV5JkLl0bKonHOdcHEZxSZEyatw6S1n8LFBpsyW/gS7nRZQ
	8buvrV0Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbvqJ-000000002N2-0ums;
	Fri, 11 Dec 2026 08:19:03 +0000
Received: from mail-wm1-x331.google.com ([2a00:1450:4864:20::331])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbvqH-000000002MV-2OtW
	for linux-amlogic@lists.infradead.org;
	Fri, 11 Dec 2026 08:19:02 +0000
Received: by mail-wm1-x331.google.com with SMTP id 5b1f17b1804b1-4bc1ec9e134so3644675e9.3
        for <linux-amlogic@lists.infradead.org>; Fri, 11 Dec 2026 00:19:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796977140; x=1797581940; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Me836gYzq02j6YkGU+CDL5IHRFjzdxmxMUjCxnxSKS4=;
        b=HXPsXYXaJ0adGVsN18vhL1w+SzhxJfvP4QlAKgWJd3KjhJwjXiAGaL6tcf+cqCtD0+
         ZuX+3Y3v/bl9lGkRdEJM3OrkYPE4EXwrm2G2Ai1eQaJ4ET++d8WLPeHJUBiYBjevVPVi
         EU1UvlCiQ9w0QGy0oCIODrOdcB3813/IMn35fHY5Wa/9Iqjy+cCwiVxYVWsT7teyGAbE
         W5KVzDAfza14K612gVHFD/Nzo8i9FXRUylvCNQhg9QIcKtvGAciiOQTQiPP9usGk2ls5
         mtCbI3/ZvYUE+mOSeQdxsEo+MTysN0Grbi0j+U/YYGMH0xUjcznalv59+8pfj24nQ5d5
         CXzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796977140; x=1797581940;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Me836gYzq02j6YkGU+CDL5IHRFjzdxmxMUjCxnxSKS4=;
        b=bK75MlUeIZWYE2dCnuHS4114REgIVlUDkWB9fd1ysHQqOXLJlEYA3LZr2MJM+RZxcU
         UzsGTutXXb63hz+D24743B70VboXd1NjEYdDIFJoEOHxAYDb59ssLBp45lDRAlMrOw2z
         ayOE47U7HCU6ssY/DEzVjpSUtAn7cdvy0mQuOQvS/YV76kZDEFjunOyQK7Nrqke9CJaF
         SAcnX/8yRqy8G3qMldzomL5gsreIYVbK4VxoYEOVeQB791ViUEyFpohzcc3fXwOjZeRp
         O58/LlgAN2EGFpmLcILdMb7dqZyTcC/A+4RjQI2jtn/qqLzWNhVP8zWdAYugxseiUZVC
         NE0Q==
X-Gm-Message-State: APuU4Z+fkNLia98Ssrr31xivGXaWh8Low+QpYQIXo0LpRONiU4rUOBm2
	CzUnGAdoK7e7ZTJ38/F6Z5R57iZN56CFLZMavIIy8Bj0Ie/6oaAMFCwdRbrPiAvB/mw=
X-Gm-Gg: AZFdTZd9dyQIdYpBcNiiKH1FVm5GyAxxEhnoqQdFKY7gpDFLFcDAUJD6NY5ASiftNcD
	2+/zDjaDINAGmsB7w5NZKX7tim2h6GXwmabNdnxcY4cccpvozI8Ux1sJT9t7XyFDK4ZJ25F0pWO
	TS+OHkPkMNZRqAnyQuAGOnlPyI9gZEbMoj2KA6woW8HnbspEg7T86k+avhJFwiZnp0+y0KCAyGy
	WBxdxDaeXD3c3kbIT2rcQc4y09TVNvQeCsP8wL/xMJFZqXl8IqTPZvGIrItpXlGyWDSWFIrds9R
	5NUhX1yzbQjv35TDv9hG+b7VEqTJX6gkhUTYfn01cjkbTgmjEUpVvBeUhGhvRmmmsJ/yYJ469nD
	stzwQ7Zp+vEKiJBT3kIMUl87QDcmbpJQNXTMI4R8RZzPzwwX/jWXlvb3QRqMz2MjYPJ8LxIlBvD
	B/ahbo124A18RSZJ9edYmmzHt8GvEdLg6Dg11NWisMTUgCa3BBmPeOJdeqroAfkygMSmeylMPQ9
	luLIs1NQta/ipMtHqtZwlPKMeBExL6dpAj3cq+QZFlsa5qX8KVQw/ycZaIsBeR5YVdj19GgmGm3
	dcRi2Gw96DtefZoV852Z9RxFN620PzLp4fOOocifUGoqX6zJVe9VgS2XwiGkvsKL2WlU+fiYwsA
	rgVxPdRCdp6FjjVgDaXHE3e7LfluPvMXvKR6F
X-Received: by 2002:a05:600c:3b07:b0:4bc:450:d973 with SMTP id 5b1f17b1804b1-4bc27b6b49amr30460375e9.13.1796977139865;
        Fri, 11 Dec 2026 00:18:59 -0800 (PST)
Received: from macbook.tail959722.ts.net (host-95-246-144-141.retail.telecomitalia.it. [95.246.144.141])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7824d4sm28334755e9.7.2026.12.11.00.18.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 00:18:59 -0800 (PST)
Date: Fri, 11 Dec 2026 09:18:58 +0100
From: Carlo Caione <ccaione@baylibre.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-amlogic@lists.infradead.org, devicetree@vger.kernel.org, 
	robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
Subject: Re: [PATCH v3 3/4] arm64: dts: amlogic: s7: add the peripherals
 clock controller
Message-ID: <axux3p3acAvbbucK@macbook.tail959722.ts.net>
References: <20261211-upstream-s7-clk-dt-v3-0-3ec9796b557b@baylibre.com>
 <20261211-upstream-s7-clk-dt-v3-3-3ec9796b557b@baylibre.com>
 <sashiko-outbox-262838@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-262838@kernel.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_001901_625404_45CBE93D 
X-CRM114-Status: GOOD (  11.41  )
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

On Fri, Dec 11, 2026 at 08:05:11 +0100, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] arm64: dts: amlogic: s7: adding clkc_periphs leaves uart_b
>   pclk unclaimed
> --
> 
> commit 6b26a8f7abf64c34323dc327ac104196c960645e
> Author: Carlo Caione <ccaione@baylibre.com>
> 
> arm64: dts: amlogic: s7: add the peripherals clock controller
> 
> This commit adds the clkc_periphs peripherals clock controller node to
> the Amlogic S7 base devicetree.
> 
> > diff --git a/arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi b/arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi
> > index 79bfa03ced9d8..d692b77acd325 100644
> > --- a/arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi
> > +++ b/arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi
> > @@ -162,6 +162,40 @@ apb: bus@fe000000 {
> >  			#size-cells = <2>;
> >  			ranges = <0x0 0x0 0x0 0xfe000000 0x0 0x480000>;
> >  
> > +			clkc_periphs: clock-controller@0 {
> > +				compatible = "amlogic,s7-peripherals-clkc";
> > +				reg = <0x0 0x0 0x0 0x49c>;
> > +				#clock-cells = <1>;
> 
> [Severity: Medium]
> Does adding clkc_periphs without switching uart_b to its real pclk break
> boot and git bisect on Amlogic S7 boards?

it does not.

--
Carlo Caione

_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
