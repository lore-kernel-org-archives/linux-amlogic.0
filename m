Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6780B606A31F
	for <linux-amlogic@archiver.kernel.org>; Mon, 28 Dec 2026 17:14:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VQuntRLP;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VLfx7gox
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:To
	:From:Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=5RkM6RFtErancg6Jk2GAEylTSsKuQmEf6wpeA/tdZeU=; b=VQuntRLPivP19ix7i4PYDL9ajj
	QmPIEmcWh0mHA14uUEh9RTl5ZZxUw1ZeTwKIdvOH0j9q0lil1uZ9SaUYS3AOmkyGhVNSXzb3nxYcr
	2gE2RbhY69S/2TLdy+tgmJ2IXev+YHzRupkwBC3ATscqAv/rNz1fBdej88lVCY9ErLXgT9D58nTUz
	IVyigVOY5jGJCsW52bIx3I1tx6WRBYUObz9yQXhdginXhC6GeIbQLh4BS2qVHyNTu3LFtZt8+vShu
	wsN/BoKEXi/Z8upCAcRTJxffVKpaUqtDXN7GUlfZaUx05O4Mfh6xj3LJiNAnxXSpwcMIrTRMeK32N
	l+ai/ljg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiEIU-00000002cOj-1XLp;
	Mon, 28 Dec 2026 17:14:10 +0000
Received: from mail-wr1-x434.google.com ([2a00:1450:4864:20::434])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiEIQ-00000002cNo-495J
	for linux-amlogic@lists.infradead.org;
	Mon, 28 Dec 2026 17:14:08 +0000
Received: by mail-wr1-x434.google.com with SMTP id ffacd0b85a97d-4ef5f92842eso3997189f8f.3
        for <linux-amlogic@lists.infradead.org>; Mon, 28 Dec 2026 09:14:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798478045; x=1799082845; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rfsuUHdOiVsLhep36zEzYZlIlGMgzmHAVxBjAsyNruE=;
        b=VLfx7goxk4bGnRJZMAgjnZtnPrXetBALThaYi2ri1BuBq1L3jsAIMVV3+YrQ7Ou2va
         UhBacnamB2PAvcS9CexC7pXLg+Oxuw/+FOUsTD/3J6Yd7wgwl+8CihBI8NMYAATmMx5x
         8aQTMbG1biSncxiavlhdAfn+NP5vOB9z3OJHlnSioDfhPd55pwSa/OqsqLpMCgz5PhuJ
         GitNc112IDcXwyJkJkb3WBs1sL+QE8nWBNkxeUrHWNAg+zgS7GDa+UyIhi3vvwvXhZrq
         gqkxwx8Ei0Kbyv8HUQFbjlupTQ5YiltwLUg9auxH3lcUGj9tkGjhKBbZm1hEzvoDIoGZ
         BayA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798478045; x=1799082845;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rfsuUHdOiVsLhep36zEzYZlIlGMgzmHAVxBjAsyNruE=;
        b=pTlItSKU9b+cHrXgV/m55xp3clAoAvBNWWvnSh4IBcjDaAZmcUh1la5lgV8cY7RJI+
         mEwH2td/mPkFkq8wCnOirl+ea6EO9AcstgH47LmqL2nMlsu7eOsSs08UDL885IfT6Qm+
         6cLmTsAAxmZKmgyAkO2GEFm4n0RfHQaHbNYlAlHaV7T6EZJO3DFlG0xPckRNP4y7W1Gy
         lsbpnw1wRZSEd3zOCPBbo6jthmIz4HgcZeB1UW/qamCzAAw5H86fEqm5jeHYF9dlpfxQ
         fCHKSGl5+5yJR+dhLoHQ7VAhaOwvGyPXyiOoq4Xgk9RcW5NLNsnMoxjmmMnVUk7hEfei
         5Tfg==
X-Gm-Message-State: AB4q+uEvV1BVDez1IN2LJ1JDGapwaKaOXvMw02j6mJRWS0B60Z6kFBJY
	MuLB5xjCg/s7b4D8saO4DnMdAwJQ0STvK6RTq5DiSo2nXUfPVWSt/lBa43zPIYhP
X-Gm-Gg: AZFdTZcPhk5ULv33jXjptvrEqCzCmj/JeJ1y8qE2hXfFKDIATHzdnJ9KF6sbPu/Rxmq
	C5jWbirz5FAlFEG+U24kQw7AG+OSBR+DwA7bwtlVtGetwLF8Eid9tKYVPzqFYCGAykXvYmpcTjg
	ZBMGrKr8zleFDbuTNUP9Lf901C6HhG0NML2ZAQBXxXgcUUAf4QZKvKvCDoqapaAkhnLt8gttvXi
	7dT+6z3MucXHiO8DHz98V+KipYGD1d35i+Cn/7+I02Kfq4lLoFCXxXLPZ5ZsKoTG6tz8PtPjhK4
	IZ27AEyj5MI2ttcnaAOiXYKexk3RJHD/ivtCl5PWrXnKBtSZWL8M1/ikZgphonhqpDPsJNMseIN
	GJyASAFiGaRCKDEz1I9MrJdlL1qJY6NoRyn5NcAeANRmgip4hjZujOP3JwXfY57gaxyIBPnLAco
	LKrYUa7jiEx5WQGt6sAvxE/O6GYVQQXPFp6v2RKJcPG/X082lpfXad1W/pSd/KDS7LocUcLSBZJ
	IoJHRUyQX1wecwEa6VGP7POjJ/qVk6timEIQeGj1V+OWqFTvWSiJJoKaXLDnWfRAEFlvD56zsv3
	gmQXrGAn18SugVqUOxgbjuDQUgvW3mWDGjhCKr5m8x358d2PhM/K
X-Received: by 2002:a05:6000:4a12:b0:4f1:3640:a85b with SMTP id ffacd0b85a97d-4f13640a991mr32168734f8f.39.1798478044554;
        Mon, 28 Dec 2026 09:14:04 -0800 (PST)
Received: from cachyos-x8664 ([79.117.201.6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f15dfa20e7sm19587129f8f.4.2026.12.28.09.14.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 09:14:03 -0800 (PST)
From: Josema <jomadeto@gmail.com>
To: linux-amlogic@lists.infradead.org
Subject: [PATCH v4 1/3] dt-bindings: vendor-prefixes: add Magicsee
Date: Mon, 28 Dec 2026 18:14:00 +0100
Message-ID: <20261228171402.4227-1-jomadeto@gmail.com>
X-Mailer: git-send-email 2.98.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_091407_212666_A5A1121A 
X-CRM114-Status: UNSURE (   5.86  )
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add vendor prefix for Magicsee Technology Co., Ltd., manufacturer of
the Magicsee C400 Plus TV box.

Signed-off-by: Josema <jomadeto@gmail.com>
---
Changes in v4:
- Resend as v4 to include the subject fix in the binding patch.

 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 5471a06f93f1..d50862e7e9bf 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -1035,6 +1035,8 @@ patternProperties:
     description: M5Stack
   "^macnica,.*":
     description: Macnica Americas
+  "^magicsee,.*":
+    description: Magicsee Technology Co., Ltd.
   "^mantix,.*":
     description: Mantix Display Technology Co.,Ltd.
   "^mapleboard,.*":
-- 
2.98.0


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
