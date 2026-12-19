Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8273A606A32F
	for <linux-amlogic@archiver.kernel.org>; Sat, 19 Dec 2026 09:38:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LbcoIzD3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=xP7zoDiKepD0kiT6Qdou1N6S/Akj1aGNtIre1Z/aMjw=; b=LbcoIzD35iGiM1vDwKM5WxtKCO
	GVfo+LhIU0VehoNGGUIJ1e7jxbo2bwiSlRTyD8n7qTaAroDfYvaOQPRv1s7aeJMj+YmEhoR4uQpvt
	SToDQIiQ9QCdN2qpURJJIlSo0f0xCIAOezvqmV8JIndDnxTFNWNBEwoSaibUEbCB4zFseR8+g+BsC
	TMuPsnZw4RHR2Bc6Sx+9l4l9P2j9i6p1U8iWT8dx1yPeHOxdaLUDamOhJvmETgJNMb4gIp7zrpRtl
	cYfvCDKW42UFW8LKiwwq/5ZCoJXYNk+B/1MMk0n3MaEmS2uldo+kOqbVcqKQq70qLiY4ijkuOBq/e
	7TljiAFA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeqte-00000004XnZ-0WJW;
	Sat, 19 Dec 2026 09:38:34 +0000
Received: from mail-wr1-f52.google.com ([209.85.221.52])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeqtb-00000004XlB-0HSp
	for linux-amlogic@lists.infradead.org;
	Sat, 19 Dec 2026 09:38:32 +0000
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4ef558eee88so21557f8f.0
        for <linux-amlogic@lists.infradead.org>; Sat, 19 Dec 2026 01:38:30 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797673109; x=1798277909;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=faZR8uDMU/d2jtyBejT2DRAeGuxU8QX8Of9T60UEErk=;
        b=K1bg+FaKJ0L+d9kpjoQefwOamPD9mQHdWvzy+uMb28VopDVdzvJczK+DnYoQouaBwg
         3Qgo7Eg9ycL4RPYsQtzg2rFO8xAmA2w2q32jl5wed0X6GZBLxPrGFmu/u5Dt01kE6xHl
         vVVxfu9RdvSHquRuc07z2w/sQIfKw9KBjxon/cLrIgxA368OKXZ36wabKHwlkEMt+doo
         YALFhzfY3uL+jWZ6cJtxjYS5oHgfN7aI+qBQRjwD6dUZfVJV3SEGC2H/fQ2mDLCXMkal
         FzXeXGyNn9Ou5bVIL4hzQYaj3xFFB20PtsD8yUD7+Yx7RbamOcBvqE96qB1A7Yq7+MrS
         RgBA==
X-Forwarded-Encrypted: i=1; AL+hErEZZMuiwVP56NX53+43mF9OK+9wpfV1wCETylNjd3yOaNctyavXWmky2e2j8rkXEMfyRpj8SWCM7HXBdZzk@lists.infradead.org
X-Gm-Message-State: AB4q+uF54afKgi4pi5RWVK4/nZAnd0EV0o61gnwiF6LvOcVee8nK2jZ2
	b86RbCJaSHPdhc/CYQakhda3efFsUgzRdHquO8NVUF1mbiS7SCNOETgq
X-Gm-Gg: AZFdTZcumi6rbWlP6+cp6V15EFvLuwpQmQ9zlUtOCcuuN7/MKJgH8V/H5Y3y6Xls3DW
	qu57qZtC7CFU0CeuYafBl8Y410CPHgkR9qqKaZLFefgqNARZoU833TKHVERQ3M7mf38azyjOVXM
	FuGJDb1I3MRhFDGvzJn5+VDAd5myNcfZ11AS+7gYZM4f6igvS0KvgPhrMixJDCdP8Khivmyhn6N
	aCVbZsETUlwYRj36Vv8jVGAvYnoX0NOdHjcRYGfMFMAl4B4Bzsxgglo9rc1LoQrZopQPmsjRlQV
	Pp2HjjMtRHn28inpa6f4FtmJrricW1g69M+/7+33QhHouOF7T/Fw38ozC52vwgDdgJTLQLA0xPb
	gFwooALYqYVvERBIbg5txsOZ8FWoPGoc6OPIuCXeojt1v7bY3oMFZhVTUCvN6aW6Ribk7tHxkWv
	fXBjUv+VlTCv08J9HrUHsgnjlYREkLv93SXcxd/QTNKRzv8QfRQRgc1TN18q1gkm2cnOF2tzm5Z
	eeQMT1GFQF0LvkyZHdSybg/+sTZ84QYWGcE6mlsKefNj1xfGp2/ObdY9ymVEPR6cYGCLzI5v+BG
	oU+7CEA0x2gsnFyz77SqSh8ssdxBbSNqdKSUErE6fEr9vLjlgo4XTPaadNKdRqUTNOnI3SGHvFV
	1JRatqB8qTEXQ/MCYxshHlGQBKawsNZhx+GzREQ1LwdK9PA==
X-Received: by 2002:a05:6000:2504:b0:4df:487:a850 with SMTP id ffacd0b85a97d-4eef52965c0mr1421003f8f.16.1797673109147;
        Sat, 19 Dec 2026 01:38:29 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1419c5dsm3079595f8f.26.2026.12.19.01.38.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 01:38:28 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org
Subject: [PATCH v2 0/3] soc: amlogic: clk-measure: make the T7 measurer work
Date: Sat, 19 Dec 2026 09:38:24 +0000
Message-ID: <20261219093827.1038690-1-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_013831_122090_E7665E39 
X-CRM114-Status: GOOD (  11.62  )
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
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On the T7, every clock in /sys/kernel/debug/meson-clk-msr reads 0 Hz.
The clock measurer registers sit behind a bus clock gate (bit 30 of
SYS_CLK_EN0_REG0). No driver claims that gate, so it is switched off
at the end of boot as an unused clock.

This series lets the binding give the measurer its bus clock, enables
the clock in the driver when the device tree gives one, and adds it to
the T7 node. C3, S7 and A9 have the same gate without a flag that keeps
it on, so they likely have the same problem. I cannot test them, so
their device trees are not changed here.

Tested on the Khadas VIM4: the measurer reads the system clock at
166.66 MHz and the Mali clock at 799.94 MHz.

Changes in v2:
- Binding: require the clock on the T7 (Conor), and allow it on the
  other compatibles instead of forbidding it there. C3, S7 and A9 have
  the same gate (sashiko).
- Patch 1 subject and message updated to match.
- Patches 2 and 3: add Neil's Reviewed-by.
- Link to v1: https://lore.kernel.org/all/20261216161258.1715473-1-tanure@linux.com/

Lucas Tanure (3):
  dt-bindings: soc: amlogic: clk-measure: add the bus clock
  soc: amlogic: clk-measure: enable the bus clock
  arm64: dts: amlogic: t7: add the clock measurer bus clock

 .../soc/amlogic/amlogic,meson-gx-clk-measure.yaml  | 14 ++++++++++++++
 arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi        |  1 +
 drivers/soc/amlogic/meson-clk-measure.c            |  7 +++++++
 3 files changed, 22 insertions(+)


base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
-- 
2.56.1


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
