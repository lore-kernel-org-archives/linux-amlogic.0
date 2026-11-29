Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2123D606A31C
	for <linux-amlogic@archiver.kernel.org>; Sun, 29 Nov 2026 09:19:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=j3tvOuvS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date
	:From:MIME-Version:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=QRRz9sFOzWSC2IoJn/db5VlQrNyvdIdGic43K1MYRgg=; b=j3tvOuvSGcy96rXaB5srdawEva
	/Mtc7PHX2SCKsehYlxMJVMaPbMXSKld/Thy6LBxgIrWNAUCJEfVCOMOiaQZfDAsMYwaZ8XiT18P1j
	lV/vuy57YBOHnEWXyoCNqcS5R8y/onAptByzv5KsVzrkiRfHNNwmW4V8whOQDdgvTueCarKvEj8ei
	QarV02/HHYj1TRtufDNvDx5gP4qabCdchgZ1dwRYSdG2I2Bpf5ASDyG/MvUm95VNHW9AIojPht2UZ
	5UEzpL0US2Xm6gCIE9+r44VLjwOlxEwEKdcfi+3U3envNfwADDFxyNPo5tJLpfheEMV7FzovkD3LI
	CcuEHJAA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXb42-00000001jHR-3EBB;
	Sun, 29 Nov 2026 09:19:18 +0000
Received: from mail-yw1-f176.google.com ([209.85.128.176])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXb41-00000001jGh-0E8r
	for linux-amlogic@lists.infradead.org;
	Sun, 29 Nov 2026 09:19:18 +0000
Received: by mail-yw1-f176.google.com with SMTP id 00721157ae682-8b10d24345dso84338137b3.3
        for <linux-amlogic@lists.infradead.org>; Sun, 29 Nov 2026 01:19:16 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795943956; x=1796548756;
        h=content-type:cc:to:subject:message-id:date:from:reply-to
         :mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+chttVh/EzqAbMNB1INbsxCIBGvPN2r5dwpmZ+zebZI=;
        b=ISBeA4ssyBrse/dNT88AkTuTJCkswI443W0Ed1Zwg4qwoRI3gb4JQ/jl/5bu88/Bad
         /ARcuaikTMOBgnrvoB8ufz0CCjzx7I2ALBTv3fHz3LykwJxB+DxE77Jw64GM/QJcGCTL
         5YMpbX979WYf1d7VzqPR5zZ0jzqr478jqjmlbjb2T58fwIAJmkd4UKBgzEjzqtsocVUy
         o2d9RfOdDpLcBI9p5nXyONb7o+6uCozQs9MB8SGeQI8B6R0KSJPAIn9AbVZ+/yE46KSK
         wPF5bLzEqGf9nB6ABp8ni2SQdCjDuHU3rgMonPEXs15YVsVZ4GiXmmedOnpH8tgCARPr
         xMCg==
X-Forwarded-Encrypted: i=1; AL+hErHm3pkeS4T03cVHDJC7RtGH1aV3gBBKRxrHb6067aEwRc06NqAww1MsX3h72zYjQECIXcPxbGbJ8OpUlR92@lists.infradead.org
X-Gm-Message-State: APuU4Z9Ell1ELsNB06N0Q/FTAriPSrTtF9lFStCXpXMUVSNQ6+HYCwZs
	M+0TxH8tq9kQx5Jp+acvUHBFWD5zwwrRq6PRbYtPgmfpcryFcIhb5bsk4izsB7ZT
X-Gm-Gg: AZFdTZd9Xj4Dy2jl6rcAX0cokzT7iODTNcx+fIN3pJdPUoG28hAGWCR6p7JzSMa4LWR
	RzAYiW/TCKOIM5SzbArrNN9GlHfES0+DdfsImjQiAn3NJgDTG5l46sgvQeCp5X45BmsIChMn3vY
	vn/X4SDCxIlB7AuLc+3hnGh8JdE+fa9xluo/v9H4txLgano6fZCB886/XCc1UdfrO8N7ytEA0UO
	f12tw5SSL2Xq+YOdtFfW8RPtysOCn+BN6/eMmy3qINrEwkmcRfRXrNhBo8kA9vHcAcJdItjrzlh
	Y1pFV34VwAMSmJHKXB0zShPaNcdXOm71qE8UhU0nGmilHJB/CX1CgLTfCiqaDkYb42gTRaP21ZL
	vXv87Nsw3Cl2w46L0x8IhryBCXtw2wSehqASNnuJ8nQtZclbAxM3SqdC24Ybn/X31XdrMi2+jYz
	X6dVkwE838vPTjaqEw6lSP0ffCpPcw+0JCUpUPqRY4LgNs+iUxbDvH3TkqZemlgOgQhI60H4x7K
	E1YUdXtT+lVZVKoWWbsm/KwC8mWuBKr28NbAwXbQHwE2GfTWfwvfi+pCGTob/g2UEDTFhEnuq9E
	2+yMxgjCRus/nsSjvryaqvRuoj3GPI8E8Rt8ueoCMW1UKhmYTS0sv68Y6sRys9NlSpVQLVxriW8
	9eHQC/BbVhNjLLM7+15fsT3on8n3AdNVLZDxzHINwe7dAmCnOB4Hy4Lgayg==
X-Received: by 2002:a05:690c:3010:b0:8b4:f787:a170 with SMTP id 00721157ae682-8b52044088dmr134086467b3.13.1795943955849;
        Sun, 29 Nov 2026 01:19:15 -0800 (PST)
Received: from mail-yw1-f178.google.com (mail-yw1-f178.google.com. [209.85.128.178])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b520354770sm116992787b3.42.2026.11.29.01.19.14
        for <linux-amlogic@lists.infradead.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 01:19:14 -0800 (PST)
Received: by mail-yw1-f178.google.com with SMTP id 00721157ae682-8b10d24345dso84338057b3.3
        for <linux-amlogic@lists.infradead.org>; Sun, 29 Nov 2026 01:19:14 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErH2irul0Y9E/TdDPFm2ZHkpSDJqhAcuwCgANYg1beFgW8V45vLSHJSeig20+WHYxFoqDELKEvHiGJE01Sv6@lists.infradead.org
X-Received: by 2002:a05:690c:e1cf:20b0:8b5:6873:529a with SMTP id
 00721157ae682-8b568735a4emr47206977b3.3.1795943954176; Sun, 29 Nov 2026
 01:19:14 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Lucas Tanure <tanure@linux.com>
Date: Sun, 29 Nov 2026 09:19:03 +0000
X-Gmail-Original-Message-ID: <CAJX_Q+21a1UVE1CCXEGQc4-pdgu_fu32ohxspg5h=Sw7zPdKdQ@mail.gmail.com>
X-Gm-Features: Aa3M54pH62T4ybibLvBqugWytfnCdvdO9DgxwEyd7hvehWQo0ii_XV3kPDqIPDQ
Message-ID: <CAJX_Q+21a1UVE1CCXEGQc4-pdgu_fu32ohxspg5h=Sw7zPdKdQ@mail.gmail.com>
Subject: [BUG] T7 SCMI firmware: CLOCK_ATTRIBUTES reply is too short for the
 clock protocol version it reports
To: Jian Hu <jian.hu@amlogic.com>, Chuan Liu <chuan.liu@amlogic.com>, 
	Xianwei Zhao <xianwei.zhao@amlogic.com>, Nick Xie <nick@khadas.com>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, Cristian Marussi <cristian.marussi@arm.com>, 
	arm-scmi@vger.kernel.org, Linux ARM <linux-arm-kernel@lists.infradead.org>, 
	linux-amlogic@lists.infradead.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_011917_095351_DABBE6FA 
X-CRM114-Status: GOOD (  15.48  )
X-Spam-Score: -0.8 (/)
X-BeenThere: linux-amlogic@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-amlogic.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-amlogic/>
List-Post: <mailto:linux-amlogic@lists.infradead.org>
List-Help: <mailto:linux-amlogic-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-amlogic>,
 <mailto:linux-amlogic-request@lists.infradead.org?subject=subscribe>
Reply-To: tanure@linux.com
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-amlogic" <linux-amlogic-bounces@lists.infradead.org>
X-Spam-Status: No, score=-3.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

I am working on mainline Linux support for the Amlogic T7 (A311D2) on
the Khadas VIM4. The SCMI server in the T7 firmware sends a reply that
does not match the SCMI specification. Because of it, linux-next no
longer boots on these boards, and mainline will not either once that
change is merged.

The problem
-----------
The firmware reports SCMI clock protocol version 2.0 or later. From
that version (SCMI v3.1) the CLOCK_ATTRIBUTES reply has a
clock_enable_latency field at the end, so the payload is 24 bytes:
attributes (4), name (16), clock_enable_latency (4). The T7 firmware
sends only 20 bytes, without clock_enable_latency.

Linux log, one line per clock (37 clocks), with a debug change that
only warns:

  arm-scmi arm-scmi.0.auto: SCMI Protocol v2.0 'AMLOGIC:' Firmware version 0x0
  arm-scmi arm-scmi.0.auto: Truncated reply - HDR:002C5003
expected:24  received:20
  ...
  arm-scmi arm-scmi.0.auto: Truncated reply - HDR:014C5003
expected:24  received:20

(protocol 0x14 = clock, message 0x03 = CLOCK_ATTRIBUTES)

Effect on Linux
---------------
linux-next now checks the size of every SCMI reply ("firmware: arm_scmi:
Add centralized detection of truncated replies"). With the T7 firmware
every SCMI clock fails, so devices that use them do not probe. On the
VIM4 the SD card and eMMC hosts fail, and the board cannot mount its
root filesystem. Older kernels accepted the short reply, but they read
clock_enable_latency from past the end of it, so the value was wrong
there too.

Two other replies from the same firmware are also out of spec:
 - CLOCK_DESCRIBE_RATES: Linux needs a quirk for it
   (quirk_clock_rates_triplet_out_of_spec).
 - During SCMI initialisation Linux logs "Malformed reply -
   real_sz:8 calc_sz:4 (loop_num_ret:1)". I have not checked which
   command this is.

Firmware on my board
--------------------
  BL2   : Built 11:37:41, Apr 12 2024, t7 projects/t7 g6adeddf
  BL2E  : Built 11:23:05, Apr 17 2024, t7 projects/amlogic-dev g31eecf9
  BL2X  : Built 11:37:21, Apr 25 2024, t7 projects/amlogic-dev g767c913
  BL31  : v1.3.2(release):2dd964006, Built 16:38:51, Feb 1 2026,
          t7 amlogic-dev-1.3 g2dd964006
  BL32  : ATOS-V3.8.0-ec8c40b03, 11 May 2024
  U-Boot: 2019.01 (Aug 02 2026), Khadas VIMs mainline build
  SCMI transport: SMC

This BL31 is the newest one Khadas has published: khadas/u-boot branch
khadas-vims-v2019.01-mainline, commit a7b06ca0498f ("bl31: bl31_1.3:
bin: update to version 3539ff675", 6 Mar 2026), which contains Amlogic
BL31 commit 2dd964006 (16 Jan 2026).

Questions
---------
1. Can the SCMI server send the full 24-byte CLOCK_ATTRIBUTES reply
   (clock_enable_latency may be 0), or report clock protocol version
   1.0 if version 2.0 is not fully supported?
2. Which other SoCs use the same SCMI server code (S4, A4, others)? They
   may have the same problem.
3. Khadas: if Amlogic fixes this, can you release an updated firmware
   (bootloader) for the VIM4?

Boards that keep the current firmware will probably still need a
workaround in Linux, so a firmware fix alone does not solve this. But a
fixed firmware would help everyone who uses mainline on these boards.
I have copied Cristian Marussi, who works on the Linux SCMI code and
wrote the new size check, so that the firmware side and the Linux side
can be agreed together.

Thank you,
Lucas Tanure

_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
