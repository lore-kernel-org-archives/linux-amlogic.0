Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBC2F606A336
	for <linux-amlogic@archiver.kernel.org>; Sat,  5 Dec 2026 14:51:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LqwUYahc;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=mieulab.com header.i=@mieulab.com header.a=rsa-sha256 header.s=key1 header.b=rMpxFuOx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ovMD2PiO4IoRoWMxtS3OddDnt5jb0Mt1lrRRHWFNll8=; b=LqwUYahcZjFM0GLZWkLPsi7FKn
	KuFlEEZ/xE8rmsR9a9tv5gf5M6kWNS92yXYq9l8U4eibYvXs7Gi7b21Dd0eDI2y3nQjEO5ZvYOLDs
	MbMEgZ3gah4U2FQ4K3dMmC2tNoqYP/1fBnMbG2rv2yuXmblds3YN1IAygxcWCK7h7fyi0a5twQeJ8
	jaYEW3KhencAcyX/SRfOZ68n+/pW+eKRaJlORxWQ556bnQ7OnfYI1KWSmIA8o/nZceC3V71sC+rIi
	uKtVjNBJAxJbcW4plP1oFSNIh+dkda+p8HjwgL8UEfOlK0oML8MLXgNK2X0Mcrc+6eF0t52bw5fjZ
	dntcXm5g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZr6Y-00000002Ykp-0n8D;
	Sat, 05 Dec 2026 14:51:14 +0000
Received: from out-41.mta0.migadu.com ([2001:41d0:1004:224b::29] helo=mta0.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZr6S-00000002Yid-2DmI
	for linux-amlogic@lists.infradead.org;
	Sat, 05 Dec 2026 14:51:12 +0000
X-Envelope-To: linux-amlogic@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=lRss5jtpCR0qYaZDZMLVUWUxyUMM4iQxcazrB/+G+kI=;
 c=simple/simple; d=mieulab.com;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796482262; v=1; x=1797087062;
 b=rMpxFuOxM/R8s4JgITeOkzF5oYohstVclsev1oyxFmSsvt3qScN9WREfHGPjTvOANhzjI3jt
 KBsuE0E/AKItd8JN1Oe36cfCU+kJcplg4vrc4V6XCKDEAvg6lAbkrqJHi97yRx3eyhsujoLlie+
 +jhoafLmwhtjv2/T4yoG3nzd/rvXgf7w4FMfyeYIZ5YZqAtde/fxj1vqmUkSFaeUkN5PRcK1sFI
 GZbJMzEl5pv2M0L5l2fT1s448EekKPx4Zb8W3ti6zqoeOJXtDkkHjAScEZ5dCCh6DBSUZMPvt99
 M7Lz7YkwX4/BR/HrIH31cTG6TwzKidZIbIKNPl2vmiMzQ==
X-Envelope-To: linux-amlogic@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id 3aacc78b248695bb;
	Sat, 05 Dec 2026 14:51:02 +0000
X-Mizu-Trace-ID: 3aacc78b248695bb
X-Migadu-Flow: FLOW_OUT
From: Zinan Zhou <zinan@mieulab.com>
To: Neil Armstrong <neil.armstrong@linaro.org>
Cc: Zinan Zhou <zinan@mieulab.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	dri-devel@lists.freedesktop.org,
	linux-amlogic@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] drm/meson: constrain the DW-HDMI regmap range
Date: Sat,  5 Dec 2026 23:50:51 +0900
Message-ID: <20261205145051.3998619-1-zinan@mieulab.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20260718090710.70534-1-zinan@mieulab.com>
References: <20260718090710.70534-1-zinan@mieulab.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261205_065108_942959_2972833C 
X-CRM114-Status: UNSURE (   4.47  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-7.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Neil,

Could you take a look at this DW-HDMI regmap range fix?
I checked that the July patch still applies cleanly to drm-misc-fixes
and drm-misc-next. It can be applied independently of the GXLX2 HDMI
support series.

Thanks,
Zinan

_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
