Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B42A606A31F
	for <linux-amlogic@archiver.kernel.org>; Wed, 30 Dec 2026 10:37:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GkKEwt2b;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AhETjcyd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=YQypGHqDpXmL04r3yA5o2hbYw6FnqjxAGkjUN9O+XQI=; b=GkKEwt2b6BhjEpjlLF2XN5cf3K
	yGkp2D2JC4/mQbuOE5V/qLFqxx1+g2splSE2ICPsE02HDGmELtS7wXb426a2J06PiR4UyRtDKss5i
	yqPQ13yv+9ocXTvu7HEjN3ia1sF7zeyChPZimQI+K64ZgiWPStz5sXjbDpzqlSp+6GWdvvywVkI3N
	Z+lbWw9yZJWS+xzn1IUtqLo9t+dYa1fAL0i30FbUxhYE4PfgGOfn29Csvv4QcCLVVGMYwrgfE3Owv
	OAHndDq+jCWhBaTyQ4MN5Xw0UJWrhMKRFQP0uIluqISRzqqS/kgTbIFdYS9hrkg4SXKzkcI0LGrVm
	Fvyo8zfA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xir3g-00000005QES-42q8;
	Wed, 30 Dec 2026 10:37:28 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xir3g-00000005QDz-0rOj
	for linux-amlogic@lists.infradead.org;
	Wed, 30 Dec 2026 10:37:28 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9DFCD403D2;
	Wed, 30 Dec 2026 10:37:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 528AE1F000D9;
	Wed, 30 Dec 2026 10:37:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798627047;
	bh=9CgG5t6LOGIPAC5v/TIZRw08aobTcn9EaGCj63CMdaU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=AhETjcydo1VYkaWkKyaRFLgUI9+AvRlagih3Bv+OUvgs/v4kAn4PCkjHM0R7v4xr6
	 By9tBjKpuHV1ktuN19oeGXX2wY+MmxyWNNc+Zp/wraOaW09rYR6tjsTtPmg4ymCOsq
	 Y4Yo6hjmM3XnKvAolqcDGkfSSFBUs+F/lj/6XZPj9ajgLBNOwuHz8ro9yu1m4ZNDhW
	 j34dPNNvTxyIMh4xaZTn35zNW6diOMgslAFOnby3QOIEnEZfi+rCTiyMy0EwfBKeal
	 Ui4fxoWzsMB0/OeI1QzvTLzbFmooj0kzFJClrX5PupJGjShlS88IPSlKu6j5ayBzY4
	 mr47yXfwTYH0A==
Date: Wed, 30 Dec 2026 11:37:22 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Carlo Caione <ccaione@baylibre.com>
Cc: sashiko-reviews@lists.linux.dev, linux-sound@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-amlogic@lists.infradead.org, robh@kernel.org, 
	conor+dt@kernel.org, neil.armstrong@linaro.org, Jerome Brunet <jbrunet@baylibre.com>, 
	Mark Brown <broonie@kernel.org>
Subject: Re: [PATCH 1/4] ASoC: dt-bindings: amlogic,axg-fifo: Add S7 TODDR
Message-ID: <20261230-laughing-outgoing-trout-36cdcf@quoll>
References: <20261229-upstream-s7-audio-asoc-v1-0-b92dba53f52e@baylibre.com>
 <20261229-upstream-s7-audio-asoc-v1-1-b92dba53f52e@baylibre.com>
 <sashiko-outbox-291459@kernel.org>
 <azOxKofVyLIcSo4v@macbook.tail959722.ts.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <azOxKofVyLIcSo4v@macbook.tail959722.ts.net>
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
X-Spam-Status: No, score=-5.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 29, 2026 at 02:31:40PM +0100, Carlo Caione wrote:
> On Tue, Dec 29, 2026 at 11:52:41 +0100, sashiko-bot@kernel.org wrote:
> 
> ...
> > [Severity: Medium]
> > Should amlogic,s7-toddr require the amlogic,axg-toddr fallback compatible?
> 
> Sashiko is right in a way here because the AXG settings can't drive the
> S7 TODDR. I added it as a fallback because the AXG sound card uses it to
> find the capture FIFOs (as it already does for G12A and SM1 though).

Yes, you should not use fallback if it is unusable for device driver
handling this binding.

Best regards,
Krzysztof


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
