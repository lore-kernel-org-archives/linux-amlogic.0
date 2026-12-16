Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5747F606A321
	for <linux-amlogic@archiver.kernel.org>; Wed, 16 Dec 2026 16:13:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ztrGBt22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=bscw80NiBXqm0QhpRo8UYtm86H86iYnEOqKqr20O0M4=; b=ztrGBt22Ma13k1cLvql2kaV5R3
	gugE8JX1/DRYT9ykw9WYamzcADu5ahgWrR3bQQVXCrDDDuOvssNmiM0sNmzcizaujhkvb/g6HydY4
	fUMqVWO2FCIaHnEFsxMuqN4zVs//I34wPU2ow5zNZIoNy5nZsS3g/U/e/FRvp2xNeMYBnzu93iJsf
	XXU4denFZ/hMzer5u8i7UQSPi74DQqzEZ9rrvWNZi3XG4PPyglrrEyVjSvbVIpJ/CgIsssbSYN258
	XbLgjO2sNKIhws2iOT94bhxewNN3nEeQRB8bcWeJC6ftyPIcbyu3Ys/gBm13snn5c1BYKTges2OUN
	jAJYrEkg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdrcn-0000000EKAx-4A3j;
	Wed, 16 Dec 2026 16:13:06 +0000
Received: from mail-wm1-f44.google.com ([209.85.128.44])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdrcl-0000000EK9j-2R7d
	for linux-amlogic@lists.infradead.org;
	Wed, 16 Dec 2026 16:13:05 +0000
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bd88ecdb6cso19235635e9.0
        for <linux-amlogic@lists.infradead.org>; Wed, 16 Dec 2026 08:13:02 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797437581; x=1798042381;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1ALOKfYbw3aF2ZzJhPAifb6pqliqp6hfULOgQXLUM1w=;
        b=2z2JZnkEqeU4e43O7+/h3AnkK2it2p79Jv5yr/fU+gRh0XqHDdvFm12JQKl+Xa/ezP
         WF5odOVI2EqE3Nj6wHtPPpZMtAg7uNveR7VUAGOeEiLKwTx1ShNRFAXhdwza6Zv07C/w
         JVsGr4cGlbcNpF4EMny9/81GZhucoPn0Sy1NWSos3OxPBjl/bLUEoWg5J9i2nUJjhuTs
         Vzvi+BW3A+gOl3/SuU/aNh7RK/c7V33bvoPx/sJM/fRvVXOQxnIl44ALS2esG+z1TF0B
         +B+zVL4mR/r1tizPNMWbdNgPQyyTTDQ5h24y+KX6wIU0pG2JqJej5EEBnRjaCvW8yVsO
         7ZNQ==
X-Forwarded-Encrypted: i=1; AL+hErENseR8wEFbvQLbm7tHTutomjfxmZGpZqg2dXLIPilq5XlvPDAXNXIYYrxlws9xHF69cQQC40DQoDqEuJnZ@lists.infradead.org
X-Gm-Message-State: AB4q+uFzEcuaP/wK6Ry/cXLd9OrTCoUkSfT2gURj0GnBiAKGiclvsngR
	wRFinXhjJXXt7qglgBkXdMoNqBKJZvra4uzSxQC0mTHVNzmj4Xh9cmr+
X-Gm-Gg: AZFdTZcwr7Ekorz0Wuyd1ay9WHFCnYfR9yYejisL+UP/Lm7UmZl6pbWZZQKV1+5Q9//
	yxjctAi7N7Qu8jH93EHD2qWlSR/XwZmRU0A9lEV1M9Sde6XZ/rVX7XjO3C5mvU6XOOyxLDr8YmJ
	LNbrzYNZ529d0VTcPc7BUb0lQn+bXxRR6lueyC1gn0I1hoUH/KpgjiqqoKbPXUCQoFCYR0c3QCE
	IIHDdZJc7sg4+fpq8SgpIIeEme5Ygpqx0SjN6+EzLbfQaBNckCXwNQVcG3FHMO3aL2bmrAHa6MH
	29ZOQhiOZjRo8ERG89R0fFfxRN7w2uuj3eaeI451wm84HtBOeMn0+zAN6dC9fK+SAQRHCsQV9S9
	qi9ajobI8+2DRFzx9i8ukieSFs1Ofjcq3bVotpjdbhnW61xtDYQ4LTMR7EtHJEea/kZxPO2AO9M
	RxtEa6G9GR2fsCH0kh9eNfobNhGd+rckfXbHZUEmd9edZCe1JQp48knW2JgvveBvf0CZC9Um1xb
	SF/9cHXiyJnNFvtB7/vGPmGrTAHVi4UvKyS8UeSHRoYPjbYNwXSTVeoxysOxEfZAu2Ilu7U+AFr
	TMEmO2BEfBre8qco/MpeeIG4huKxMkOkqEGugsanCE3HxU5f3hPHZd3uFgmp2A1AdovBGNTpmQh
	sG8QHuo2oUKZgN4LuC1XF7hrt11IWWaHOlrZ7sQ3imnke9mI=
X-Received: by 2002:a05:600c:3b8c:b0:4bd:9511:486f with SMTP id 5b1f17b1804b1-4bd95114e9emr35146355e9.9.1797437581432;
        Wed, 16 Dec 2026 08:13:01 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8968fc11sm146677675e9.0.2026.12.16.08.13.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 08:13:00 -0800 (PST)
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
Subject: [PATCH 0/3] soc: amlogic: clk-measure: make the T7 measurer work
Date: Wed, 16 Dec 2026 16:12:55 +0000
Message-ID: <20261216161258.1715473-1-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_081303_838792_CAD52C05 
X-CRM114-Status: UNSURE (   8.40  )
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
X-Spam-Status: No, score=-13.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On the T7, every clock in /sys/kernel/debug/meson-clk-msr reads 0 Hz.
The clock measurer registers sit behind a bus clock gate (bit 30 of
SYS_CLK_EN0_REG0). No driver claims that gate, so it is switched off
at the end of boot as an unused clock.

This series lets the binding give the T7 measurer its bus clock,
enables the clock in the driver when the device tree gives one, and
adds it to the T7 node. Other SoCs are not affected: only the T7 is
known to have this gate.

Tested on the Khadas VIM4: the measurer reads the system clock at
166.66 MHz and the Mali clock at 799.94 MHz.

Lucas Tanure (3):
  dt-bindings: soc: amlogic: clk-measure: add the T7 bus clock
  soc: amlogic: clk-measure: enable the bus clock
  arm64: dts: amlogic: t7: add the clock measurer bus clock

 .../soc/amlogic/amlogic,meson-gx-clk-measure.yaml | 15 +++++++++++++++
 arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi       |  1 +
 drivers/soc/amlogic/meson-clk-measure.c           |  7 +++++++
 3 files changed, 23 insertions(+)


base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
-- 
2.56.1


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
