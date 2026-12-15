Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 377C8606A324
	for <linux-amlogic@archiver.kernel.org>; Tue, 15 Dec 2026 10:36:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Rjf7pf2i
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=B43lO3gF5XYhybVJPVlwnuzqI8aLrHONP/94f8OewG8=; b=Rjf7pf2iiSZT5nnYc3MWuo3mCM
	G+ymmci26jQ3uWYSeTuHuP1Q7bWrTJ8XqOpl2eyBL75fkX0D0XstnpvJX3bVhrXOXZxi77i9H133N
	yEV8zJGv6Ze0frIJw1ZMbGPQ3ZREriXaSVoDC9kYXE4zz3SdT00aRNwOK1LtcS/2Ja7l0udmRu6qq
	fOqvqrc7Csvo9ghvqhiLFcYAqBICYsZH/ufXuySSclkcxdrpKDCvECrau78aMXLd0k5dTsGJjx0k3
	ZFAlyBFSS9GP7bTf5rAKsjJ1lJFx5ZAWIQSV7R4FRz7ABh2OUC9t4ZlAeISuylMvQfNP2liCQx71S
	aKuzH4Uw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdPtM-0000000AAyw-3s1j;
	Tue, 15 Dec 2026 10:36:20 +0000
Received: from mail-wr1-f46.google.com ([209.85.221.46])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdPtJ-0000000AAvh-0UTw
	for linux-amlogic@lists.infradead.org;
	Tue, 15 Dec 2026 10:36:19 +0000
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-490d59c3edaso398333f8f.1
        for <linux-amlogic@lists.infradead.org>; Tue, 15 Dec 2026 02:36:16 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797330975; x=1797935775;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gO1UMmwalhe0d5H8BFHnZnSCrJBS3E4B8UACK1iFO+I=;
        b=JMdUolPwBnXnXUuU0MrWlHHCgNrzcre+RQS3oGaDuIMxtaWZpFOGvUvIJ34UZC/8HD
         KJBPbhce1n6SPgQDE+a+jPSIn1EZZunDMNOmKsc3aKG/zhl1urel2bo+vvc7qiBJhV5i
         OPP3JU6qhJB28czqF+eyL5xKNBCXELiDTfTzIFiEtY9rpLP0jKmZMEbBj62We5xMLmsW
         4jbOQwYHdCtaj+BkwRER1tavmEBcxfIFxx9p8Hyl04bezHwmm88UdGFivDgmdqbj11zj
         b27ZhKaB4sDibpu+zuM/bWXzduvunPpYGwAIzJej38k38sY/gVyMYVR1/hDzPZyvI4n5
         O8pg==
X-Forwarded-Encrypted: i=1; AL+hErHdBxS4I86dH7e8rpogLWc7mEuuZPtJ/RDcxe5XxONrV1F+J/eV/GIFMSFgvdzWkyhZ58KACYBziXu1bosv@lists.infradead.org
X-Gm-Message-State: AB4q+uF6gfV+URsUXc6ZSFfqrcxzJdqI23Sw9Qriln+kuevd5+PNEpQ3
	q5j9eWlbJaMB1gdwRpEZa/rXMS1k1QfunU/oGMTV/EooE23O4VxgMJMk
X-Gm-Gg: AZFdTZeF3DOY334PAydqGOqlvhC64OOKe7TUlnbx2eHM7gq1OfVN8xefeuBe4MpOg0f
	oFTPnVaq4gJm5ECizZ5whiYMku+6KLQjz28N5j2rB0oqwLfFdBBN1BDbOeM0czNvX2lH9TtZt3p
	XLEteyx4YIHyd2qTpaTmMkg5h8TIqgCQrYju1popVQHHW+YeNQMAdSW7Ox6gbF4LwF+htsdcLP5
	jrIRzbSfCsrIny4biwhKzH+GBH7aPQP3asoFnPyS0oKGDwgbTLpUpYhsyoQHH0HyVayngjDRFxG
	q416eOJPQ1UXXNQ70mVweNIsU8KuOPzFrR0ow8QK10+c8ZCDoqPZJyofmDpF5BbwmdP4e1ZBxYg
	5Yvi394j0WnILgz9YQ5wyy+h/gHD7fFs/nGzcXnFLqjRO6TLBZVo2e163B/xm5bU8u64ECvK8h3
	KPvwExUARj65p0ZtWCiuqraVr6G7PwaGUq/g/2YyNl1rbEOPqcNcn9qe0QvjFjKdkIFSlOZ7jNn
	oJjdCDqqm2I/ev/YVmdSJ5AWbepEkxtwj56FQKDPAKKDrxt+o/eRHixnulp2c5TVLK3aiEUokbd
	gCAprfEsh3iSPoWi0urRSqtBIszcBD/cUKoe2iF26g+6AX2yMHi8ITZc9oxH79LFpTgy2WujcEG
	e2Un1WSGCZJUfYW8hsGqUnO5s
X-Received: by 2002:a5d:6f11:0:b0:4e4:634a:d33e with SMTP id ffacd0b85a97d-4e90bad0f1fmr3476226f8f.19.1797330974612;
        Tue, 15 Dec 2026 02:36:14 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e977cf782asm2611452f8f.6.2026.12.15.02.36.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:36:14 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Boris Brezillon <boris.brezillon@collabora.com>,
	Steven Price <steven.price@arm.com>,
	=?UTF-8?q?Adri=C3=A1n=20Larumbe?= <adrian.larumbe@collabora.com>,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org
Subject: [PATCH 0/3] arm64: dts: amlogic: t7: add the Mali GPU
Date: Tue, 15 Dec 2026 10:36:08 +0000
Message-ID: <20261215103611.49320-1-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_023617_166849_B6B68900 
X-CRM114-Status: UNSURE (   7.92  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.0 (-)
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
X-Spam-Status: No, score=-13.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The Amlogic T7 has a Mali-G52 GPU, like the G12A. Panfrost runs it
with the G12A power-up sequence, so the T7 compatible falls back to
the G12A one, and no driver change is needed.

These patches were also part of the T7 display RFC [1]. They do not
depend on the display patches, so they are sent alone. Since the RFC,
the &mali node of the VIM4 is in alphabetical order.

Tested on a Khadas VIM4 on next-20261211, with the display RFC on top
and the PWM clock fix [2], as the GPU supply is a PWM regulator. A
Plasma desktop runs on Panfrost: no GPU fault over six display
manager restarts, and devfreq switches between 250 and 800 MHz.

[1] https://lore.kernel.org/all/20261213100421.907799-1-tanure@linux.com/
[2] https://lore.kernel.org/all/20261202115324.269132-1-tanure@linux.com/

Lucas Tanure (3):
  dt-bindings: gpu: mali-bifrost: add the Amlogic T7 compatible
  arm64: dts: amlogic: t7: add the Mali GPU
  arm64: dts: amlogic: t7: khadas-vim4: enable the GPU

 .../bindings/gpu/arm,mali-bifrost.yaml        |  4 ++
 .../amlogic/amlogic-t7-a311d2-khadas-vim4.dts |  5 ++
 arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi   | 64 +++++++++++++++++++
 3 files changed, 73 insertions(+)


base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
-- 
2.56.1


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
