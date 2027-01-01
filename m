Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69047606A31F
	for <linux-amlogic@archiver.kernel.org>; Fri,  1 Jan 2027 23:33:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pM/G5L92;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=yRqSBJxc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=45Oj2COmO7FTRy2NuNTGiqUEU877lpw4tfyQ7DFZFMU=; b=pM/G5L92cAOTEpbp6mNa/XBTWX
	pUiAviwRgGcz3VvLeFFeCDeCo9Qe91JPbhVOb+QZQk7UjdR26ReL5cnN0tEaLSE86SKt9r81AV/W9
	4vfOfEXdwsZPVe5Mn/65Z7qV0xKSDbZlhIwDP63RwRJXxZXJ40so98NOEvh1DUwNx5G1DtmdjzfS7
	cpDm1hi9kjihLkJLo+RQqY5a2Qp/YWe9ZcWMDpXrUCJTBkUn4joT1DiyX+6rikAlMwMh7kG9MXB58
	Vj0GlH0yGpA43GYx1pKuJtWwIAOXZdLwskPx+U3E7/p9ius5hEYULnbPEkYGpnJqF+GZYPmaOk4Zj
	whEPSDqg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjm7G-00000001zWh-1hC8;
	Fri, 01 Jan 2027 23:32:58 +0000
Received: from smtpout-03.galae.net ([185.246.85.4])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjm7D-00000001zWJ-1J7q;
	Fri, 01 Jan 2027 23:32:56 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 574994E4059C;
	Fri,  1 Jan 2027 23:32:52 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 22E81608D0;
	Fri,  1 Jan 2027 23:32:52 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 59EC511550051;
	Sat, 02 Jan 2027 00:32:48 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798846371; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=pg53Tp+8DFDEYu5cijKPI27nlKNHnAlVaT1uD2J3cQw=;
	b=yRqSBJxcdrRmwoPPoOwkn8gTg6pMajOXTfg5+Q5e0EENKYTUyo5DWuHLpkuW1iz/zZAzgH
	Wt5LfBOllIM9HLBDHxPR6QWlr99fumaf8ZvGggnqOLPf5FLPE25n2AZ08Uun/AAapwI3a4
	yK+Z1VTySewrpwn4FY41VBGo6FE2VKKXpZtQ1/qnCfdDzCuxDZzyk04rXWZoT4mIx9VkOQ
	YDPiZ2byYiFPqiy3jx0tvvDyy7wDv1tx0IVfr3ZRIY7SHuc+YG/dxlOjp6RDM4q/MHLaNa
	08/ctY2i0wnfQ8HelGFw8Lz4rEgxtMozR2dNGGYFrLDisHDl4yzHt88lBb3eIg==
Date: Sat, 2 Jan 2027 00:32:47 +0100
From: Alexandre Belloni <alexandre.belloni@bootlin.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Igor Velkov <iav@iav.lv>
Cc: linux-rtc@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] rtc: meson-vrtc: keep the alarm across the hibernation
 snapshot
Message-ID: <179884633931.3057784.16034208375482583820.b4-ty@b4>
References: <20261117-meson-vrtc-thaw-v1-1-b58a2c3919d3@iav.lv>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261117-meson-vrtc-thaw-v1-1-b58a2c3919d3@iav.lv>
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270101_153255_492348_6B39D9CC 
X-CRM114-Status: GOOD (  10.46  )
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
X-Spam-Status: No, score=-9.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 17 Nov 2026 20:13:03 +0000, Igor Velkov wrote:
> SIMPLE_DEV_PM_OPS also installs meson_vrtc_resume() as the .thaw
> callback, so the alarm is cleared as soon as the hibernation image has
> been created. An alarm set through the RTC (rtcwake, wakealarm) is then
> lost: with hybrid-sleep the system suspends with a zero wakeup time in
> the SCP and does not wake on it. The alarmtimer is not affected, as it
> sets the alarm again from its own suspend callback.
> 
> [...]

Applied, thanks!

[1/1] rtc: meson-vrtc: keep the alarm across the hibernation snapshot
      https://git.kernel.org/abelloni/c/7d8661bf8b87

Best regards,

-- 
Alexandre Belloni, co-owner and COO, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
