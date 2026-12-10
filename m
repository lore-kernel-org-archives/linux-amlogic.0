Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CA6D606A6A3
	for <linux-amlogic@archiver.kernel.org>; Thu, 10 Dec 2026 14:59:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hBgq1rGH;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=JjMSfB22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:MIME-Version:Message-Id:Date:
	Subject:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=x2dPyewzVePPKcsxxsS/i7ndFR8De5XBFYxfz3DjXD8=; b=hBgq1rGHdwrsodtlR7PNJ0NYdN
	suGeN8meiA0KbUUuGeEGF+X2P0xvtsejJLxMjVlYCL1pC368NX3tnp/vg/zMPUE+v8TcKtK2YHtcD
	NwKTeGx4ZNT2vpsP/PaciqN1fo1acdAA21Te5SH5S7EEITVYsG7nOoW7exPEIL+1FzAEVdnbq2bKy
	zHmlbgg7b6h0yyZvoG3CJD+gFSzSfi+Zaya9Tf/l/3KAiUksfA9eqyxa+FvrnYJkwQKh42RUIjFfA
	u3JThbHGLBesZVDwl3NfsTcDoVg85MkjBAg9cqZYSDGJpo9l9FgSbRv1JMiI9gnb/GeKYUeNLgvdQ
	EKr3m50g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbfbr-0000000FdWO-3MTy;
	Thu, 10 Dec 2026 14:59:03 +0000
Received: from mail-wr1-x42e.google.com ([2a00:1450:4864:20::42e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbfbd-0000000FdC9-2Uda
	for linux-amlogic@lists.infradead.org;
	Thu, 10 Dec 2026 14:58:59 +0000
Received: by mail-wr1-x42e.google.com with SMTP id ffacd0b85a97d-49412eb1474so1574325f8f.3
        for <linux-amlogic@lists.infradead.org>; Thu, 10 Dec 2026 06:58:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796914727; x=1797519527; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=m2npIKI9dH8JvKqvycEOO4s1fZbb7xCgM7G6hn6Bdeg=;
        b=JjMSfB22PMJFSnKbtIcJnjBRwKhNWIrFmeWufmNakyPQc24AK4Auk09MFzfgyvLObi
         hInSYGusWGZ7CQWCOztI3Ker92Y2cRltQGZqnLsfFhe4/WAy/LN0FdKQnB2x0y2h29Dq
         uSuvwUriaVYiBWikNGc1+0UGPuDjEHmXcl+M3pX6Y6sNWADhNenWR6CYXIYMxGH+OAaL
         2CGGreLYIdmZsGrjYg2WNJ9CflSsJOXRxeilTw6FpW49QxLVQqM30+w2qD93WjQZ8ELj
         SCL1N1T7tyrCfmlnDBqianDnkJcGANC+bzfX3yaGZfWCObVYKqSxcHa/uocWm0dSOlXi
         FXHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796914727; x=1797519527;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=m2npIKI9dH8JvKqvycEOO4s1fZbb7xCgM7G6hn6Bdeg=;
        b=jsLkCWSEgPYZZLZkSCb0ujRbeZ2uV3KXN1xcYlc6uTgvAKy8w6Yru5HKnwx5y0l1Bf
         7t+Gx3jt9/DX+aTJkxInpG555GjZbm9sfHbPSLZTrUEYetKNxlpYRG3f5wLRvgJAuMEn
         RlBEtFrV1nvmE/3b8bNmXRQ17Q8rT43tptnJU/y6OUwiHGTxNHB5gXk9iVV0ODqdo9Sc
         J6CQUkmpc+GE/mvOfdFU1zNhe7kZEnkBD+o/IP6+QmTR5bNUM/WzqinvZVP0aJEKgTdK
         oTLUleNKLSpqatzU69CNUB8mTwm7J0rSImisCOjyLtk1tzSJn07ljXU83wqpDo7pjo4c
         AAfw==
X-Forwarded-Encrypted: i=1; AL+hErHjn29odduWBQCsBovtULqjK7lCv2ETsSmztdtHHB1KRnZxzO42bxvyDNPrvfWBRVyrCLZ4iMcMNaNxXRtA@lists.infradead.org
X-Gm-Message-State: AB4q+uFf/dqxN4y4B2TAQUq2HziUYpFP+IPVJTvoOl1MfRyTGR9s7Oxl
	4pqL1ntbqTz17yzKrfdFOBSKmywMuWLjmUVFo5qSPD8mHJQO90o9/Kl57wvM1UZtGVk=
X-Gm-Gg: AZFdTZe8HoKmq5GNfU3Lf4TAWF0KpqfBrWsR3VtuuoxpUctbU5Ad+JUSZIMjdL5QWqc
	OJeaf9C7f9XDXbvL5w2qBS+TNLVvly+H0BqVqwDsti+8NdYN8dVHHhXeeXumF2op+I68Qlqtu57
	eRSJKwRkq6cKBsl4XYRXwP9Q81god8OOcqxyBqNn/xYejrUJE6pTAJ8vhqf4XedcLz6FjIX33MQ
	vtpETYhJyTxhMTwLYuYRcGDoxDRvlkcd1Q5leyOVdjGJ6559wts2lq6V+83LlOpu36jnU/Esad7
	4QjutTY1Az0Qfnhr+qkmbK4wJ7iBR8AXIJSdiSR8WCjjXC4B+Tqlm70zMVq+qjc/zsNBqMDrG08
	RdmYKqtEAS+9dimKXXuwUf0PiY+r/xGe4obf+CwAsPGFol4g77YBx+JUBCQbHGYm+Oc+jmsnYMN
	Wwu0nLAWQS+/7ROmDRADzQF4ClM8W/PICCwwhURESY6Av+Or7fB5XHAmRMbYKIkmlvXSojniJ7A
	srEcJ69zDE315wLLSGTrzC44tCVi5VmaFb/bz06FzAX3tPnl53z/gXIrhxPigoaNOJxtmbHnEoY
	nI6CHFUffJ1OrF3TQDwLNYAcykIQ6MxaaWSw6ZYp4GlBMRfwRHTuxcpuMVWIXvGWtS526o//Gbk
	uckhCkUwZ+uCMNyiSu7H2z3exBYA1bjTa9ULS
X-Received: by 2002:a5d:5f51:0:b0:4aa:d196:f329 with SMTP id ffacd0b85a97d-4e04bf2c0b1mr11477011f8f.27.1796914726921;
        Thu, 10 Dec 2026 06:58:46 -0800 (PST)
Received: from macbook.tail959722.ts.net (host-95-246-144-141.retail.telecomitalia.it. [95.246.144.141])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0298aa84fsm13578901f8f.45.2026.12.10.06.58.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:58:46 -0800 (PST)
From: Carlo Caione <ccaione@baylibre.com>
Subject: [PATCH v2 0/3] Describe the Amlogic S7 clock controllers
Date: Thu, 10 Dec 2026 15:58:36 +0100
Message-Id: <20261210-upstream-s7-clk-dt-v2-0-1b6840d5905d@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/22Py07DMBREfyXyGiO/81jxH6gLX/uaGpqm2E5EV
 eXfcRIkFrAcaWbOzINkTBEzGZoHSbjEHKdrFeKpIe5sr29Io6+aCCYMZ6Kj8y2XhHakuaXu8kF
 9oUGD0Mpo7NGRGrwlDPFrL309HTrP8I6ubE0/joSfc6WVw/YLq+wDZf6gZAA0QUqjhR8WsRWBz
 UjdNI6xDI3qPXTWi461lvXOaqmdMGit46B8QC6h89AHso06x1ymdN+PL3zfsIO5kP99XDhltNd
 BGW9a34F6AXu/REj4XPHktK7rN+f3eCNMAQAA
X-Change-ID: 20261028-upstream-s7-clk-dt-f5b25465e9ec
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Carlo Caione <ccaione@baylibre.com>
X-Mailer: b4 0.16.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_065850_007095_091612FC 
X-CRM114-Status: UNSURE (   7.41  )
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
X-Spam-Status: No, score=-12.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The S7 clocks come from the firmware, over SCMI, and from the PLL and
peripherals clock controllers. Add the SCMI node and the two clock
controllers to the S7 device tree.

This series depends on the S7 clock controllers series [1], which adds
the bindings and clock IDs used here. Jerome applied it to clk-amlogic.

[1] https://lore.kernel.org/all/20261120-upstream-s7-clk-v2-0-856cece3b9f2@baylibre.com/

---
Changes in v2:
- Prefix all the SCMI clock IDs with CLKID_SCMI_, so that they can't
  clash with the clock controller IDs of the same name (e.g. PWM_G to
  PWM_J are peripherals clock IDs on other Amlogic SoCs). The values
  don't change, and neither does the DTB.
- Link to v1: https://patch.msgid.link/20261123-upstream-s7-clk-dt-v1-0-95f46d67d8b4@baylibre.com

---
Carlo Caione (3):
      arm64: dts: amlogic: s7: add the SCMI firmware node
      arm64: dts: amlogic: s7: add the PLL clock controller
      arm64: dts: amlogic: s7: add the peripherals clock controller

 arch/arm64/boot/dts/amlogic/amlogic-s7-scmi-clk.h | 27 ++++++++
 arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi       | 80 +++++++++++++++++++++++
 2 files changed, 107 insertions(+)
---
base-commit: 49db8ad2807a09ca535c26eaac1b4dfe13b8db9f
change-id: 20261028-upstream-s7-clk-dt-f5b25465e9ec
prerequisite-change-id: 20261026-upstream-s7-clk-3fbe6f33652d:v2
prerequisite-patch-id: 9ce04eba818962dbb245b10f1709937eb8054600
prerequisite-patch-id: a02fe1ec065748194293c458aae0bd6f6e7f152d
prerequisite-patch-id: c04475f82637c268ace81e969b67c159a1b0ff4a
prerequisite-patch-id: 8b60ed5e40d0bda09cc368292cdd7cffc621fd8d
prerequisite-patch-id: 7e4acbe8258ab4bf7b5bfcaa0c7b764b011d8105
prerequisite-patch-id: b9efe5d77d21ce83acca108e1050c5ae1dfe9701

Best regards,
--  
Carlo Caione <ccaione@baylibre.com>


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
