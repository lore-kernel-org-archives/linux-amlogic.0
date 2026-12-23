Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0FD5606A333
	for <linux-amlogic@archiver.kernel.org>; Wed, 23 Dec 2026 03:23:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=e+HolKNW;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rpe9P4Eo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=9SGdTLpRB9823Amasiyxx15uTUKECp1b/2Ig0/miCt4=; b=e+HolKNWcMl3nSlqlkL5nn6AcX
	KI3x+VouDH20ak343SA91Cf4p8h5z7fEGkwIT+zpUCm/AlU7qRbBRy9hkrrOt1quUJKtUmSeSmZo6
	AysW75m3Mh2iIWF/4IRDD2PBVw17Q7SRPqZj49FI4c0Hm3Xdq6+Z/s0Zyzft55+WFUlNNPAUQevN8
	BYi8nFW5VJ9M3f9vPAN1f0X1WQrTUbLt5BeIDeB7nxAu/hVa36pvb3m5cMY2qGfGaMwiGb59kmKgR
	TEUmkkMERqLGJRTLPdXcqnkRfcc907WCdxGkSjt7YElCOISKH8LiymgpoaWQBlMFncn0ZT4zDYXqI
	d1cRA4DA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgCww-0000000C3n8-2MA3;
	Wed, 23 Dec 2026 03:23:35 +0000
Received: from mail-wm1-x32c.google.com ([2a00:1450:4864:20::32c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgCwt-0000000C3ll-394F
	for linux-amlogic@lists.infradead.org;
	Wed, 23 Dec 2026 03:23:33 +0000
Received: by mail-wm1-x32c.google.com with SMTP id 5b1f17b1804b1-4bdbc3dd062so10569225e9.0
        for <linux-amlogic@lists.infradead.org>; Tue, 22 Dec 2026 19:23:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797996210; x=1798601010; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=chV7d6w12rsjjc12b1idrgvzt2H/f9eQ+41Tg48bZv0=;
        b=Rpe9P4EocMVp91/niDC+Km3vHcS9zlHKEHWa45hIvD9KYmaCwltpBIeoS6RySTL7wz
         AdH+iOMYURzwqIp9u+YX7Vrb4Nb3bRdpd1ygRd+N+b6NgxrJYaRuYhAgIwTGppBmZu9y
         VD0bLtv7qW/gGCuCx4jNVY/JIWm+6jQyj1jKMVCNHt1m9daH4hOkqfcZZhlLq6H6YkOR
         gPcPGf6zXaWTwoHV7XcGgatonH74LdTnWEvJcTepj5enbE+EAuYYm7JdjUx08kPuHeSs
         y3ETCrvSnxJEjuU9qv6MLxnHuec7YMnAe1keUDDGtQ8eXFEIFB4lyGRSTlaL4iDx/ZP7
         4e7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797996210; x=1798601010;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=chV7d6w12rsjjc12b1idrgvzt2H/f9eQ+41Tg48bZv0=;
        b=CVMuuzhB/TBbOjGYk3fO3eURWhMKiZ1CniecpoZzrdZZ+ClfbGb+lz5S+kR3IpPruo
         7bZtCXk8JOZh1VPdkA4mGEw1NK0m2gQoFSa03TkWNm/CjlcbOvcuO1KhcOvoIzH+SB+X
         40fTzdZ8eyzGgN54HpjKeZVksqXeW91AZTHy6NJALx7QDbiHsdnlnjFBPM8AUMduJTcZ
         c0eNrN0VHHsuMIONIjDyl/UlWW1EqhoyoBtxQcyTTitHyf2I6xuy2EdGfGnGsKdXVIxk
         A+JJOFeNptC0EHhMmrtJsFDMIDV2ZVxPfrwz61BUF4/+/0rPFqrAgYG3DtPJ+rB21Sen
         eoEQ==
X-Forwarded-Encrypted: i=1; AL+hErFkqAs3vOAoemR8xrzNWsmSSbOTFoceW/qU8q8uokpIFOmjaU3wb0fLDofYj9uEo+Svh9OStcFjU8xdE98Q@lists.infradead.org
X-Gm-Message-State: AB4q+uGEoeEkMyQCgaPk5C0Muq8RgQyDoQmcXDLyk7wZAz48yowiiDN4
	6yRSNlq8s6Zqe17ENoAPCWGyWjViSR7OwjoafY2QnfQnAtKRAoMNvDas
X-Gm-Gg: AZFdTZd1KQ/ReFjElRmxOxAWRzb+miolQN7l9H+HT3cQceYygS5Vhcl3g1P2J8vo8ye
	At0nL4wye2fWHnlsKELqXHQgFxYRiQBEROHCCm8lmqvlHkmKeLElOsIOkDNibCrS/rC1b7STnoH
	tPsFIBtoo1PTEXgoK1/nBOvHxd3Tt/NoIc+pF/MSGUL5LieOR5NPmO+fOpPqRgIIhh2uEkKE01D
	zxawfS1dZ3B9wt24MyEwiC/fO2jMTpq3eDcQudqInewXy3fdcKd8Ym9/72/0wW3AEBRfb/hMCLz
	XGt4JmWhVWJQiZyk/BQZ/qFXBMppncv1ZcI86LYU7Tjgz1ztCinBwfLCprBMkDIVwFG4HyI0U4D
	h8mZGsCcxjOpOmIFAE7KRepFnBSHtmCPQRCOPPjLDlTOsMr8r6/Usj3EP9rZBs0aN99RPmz8PFK
	QEHnGEaMeWBBEGfIFL25bKe3xcfS7UcCnWmodirxTn9T4orJ6+rQ/MNPIIm56i0Nfn72Z/9qWnx
	D8vRkzT1KFDhtLTzJRWmIF7ue3nf12G5/K3/JClmhd4P3mhHAX41had5U+2er5jvR9E3rin8AtL
	0M+xrkbnj+ON5HnLQuyM47Tg5bunKt4HJi7tvxk5jvIv9q5CCjSlKKa2VGc4
X-Received: by 2002:a05:600c:46c6:b0:4bd:d54b:90e1 with SMTP id 5b1f17b1804b1-4bdd54b9cb2mr44733165e9.11.1797996209610;
        Tue, 22 Dec 2026 19:23:29 -0800 (PST)
Received: from shan-YTG-XXX.. ([191.40.27.22])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1413a3713sm1330037f8f.11.2026.12.22.19.23.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 19:23:28 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: ulfh@kernel.org
Cc: neil.armstrong@linaro.org,
	khilman@baylibre.com,
	jbrunet@baylibre.com,
	martin.blumenstingl@googlemail.com,
	carlo@endlessm.com,
	bigeasy@linutronix.de,
	clrkwllms@kernel.org,
	rostedt@goodmis.org,
	linux-mmc@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-rt-devel@lists.linux.dev,
	baijiaju1990@gmail.com,
	ShanShanZhang <shanshanzhang711@gmail.com>
Subject: [PATCH v3 0/2] mmc: meson-mx-sdio: Fix timeout races and thread IRQs
Date: Wed, 23 Dec 2026 11:23:05 +0800
Message-ID: <cover.1797996154.git.shanshanzhang711@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_192331_835545_B47B80F8 
X-CRM114-Status: UNSURE (   7.11  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: 1.5 (+)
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The first patch fixes races between command completion and the
timeout callback. It gives one path ownership of the command and
arms the timer before the IRQ path can take the command.

The second patch moves command IRQ handling into the IRQ thread.
This lets the driver keep its existing locks on PREEMPT_RT.

Both commits were built for ARM Meson with W=1, with PREEMPT_RT
enabled and disabled. A userspace harness with mocked register and
timer operations checked IRQ-first and timeout-first completion,
response reads, and command chaining. There was no hardware testing.

Changes in v3:
- Split the timeout fix and the IRQ handler change as suggested by
  Sebastian.
- Run the primary handler's work in the IRQ thread and drop the raw
  locking changes from v2.

Changes in v2:
- Explain why v1 kept two handlers. No code changes.

v2: https://lore.kernel.org/all/20261213123222.218791-1-shanshanzhang711@gmail.com/
Discussion: https://lore.kernel.org/all/20261218072923.kODyqLs7@linutronix.de/

ShanShanZhang (2):
  mmc: meson-mx-sdio: Serialize IRQ and timeout completion
  mmc: meson-mx-sdio: Handle command IRQs in the IRQ thread

 drivers/mmc/host/meson-mx-sdio.c | 95 ++++++++++++++------------------
 1 file changed, 40 insertions(+), 55 deletions(-)


base-commit: 7cc687aec9c3ea7a341d9e3f691266c67ac5c2f3
-- 
2.43.0


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
