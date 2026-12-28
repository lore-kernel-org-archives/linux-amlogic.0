Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2B3B606A682
	for <linux-amlogic@archiver.kernel.org>; Mon, 28 Dec 2026 12:00:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nMjCS0RD;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uwvAE81Z
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:To
	:From:Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=k6ha5zg0q164hDvJAX79zvupunK5bsyV5dlK8bcZfbs=; b=nMjCS0RDeYw/tCwz4I86CbFUN8
	qo4KF39w3cEysMe1QMBF4x04nB3eWdOH/C2KhmnH73Fw9VPrIF7cXRzRj0ioMQYNQ6teIK777kphs
	3BR9txTBpowBKA/3kXEfXFqruVso3InIXHCVfNl9QCogtQTh+PGR6fieW9voFeHutm/7wkAbClygK
	sajQmDSsThtbYsGOuYUu3TS8p/4nsoL2hZsxLyLWRmTH8OMeTJ2WPGVi4/lLYOHOkZUT6MNtkCMaf
	ddPLCcnTCxLpihhfXQsulV9cfJXHU2rakL6ol+dYQIADibmn5gGfwoXizNKQpUKdxoYSRghNcDMAZ
	1pomeXzA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi9P4-000000029yr-253J;
	Mon, 28 Dec 2026 12:00:38 +0000
Received: from mail-wr1-x42d.google.com ([2a00:1450:4864:20::42d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi9P1-000000029xL-2fBk
	for linux-amlogic@lists.infradead.org;
	Mon, 28 Dec 2026 12:00:36 +0000
Received: by mail-wr1-x42d.google.com with SMTP id ffacd0b85a97d-4efcbe2087dso3389898f8f.3
        for <linux-amlogic@lists.infradead.org>; Mon, 28 Dec 2026 04:00:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798459233; x=1799064033; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=uQQOYsLXd7/9USmnolq6HeFuVzJJ7B/SvcoY65O+WeM=;
        b=uwvAE81Z6kcyvVS+9fUD0xWVQXRX7RHpV8+GM7CDmGysHzAS+M8ekw1hZspmFK+g4P
         wD1bbmIRCI/axZPYOYGIRI2ffNt+5Sp7YcRgXVFEkORbhlIBvdBl5PHScNdVfB9ecjlz
         vFUdSuf5Q532Y38vuSJxB1jpqWIQ4Q64A+7RFBbAynO7sTbLTAEpNdcqygVvYb411Gob
         t1YLdM5bt80JZzLrPbTn6ml2Wt2SE1ibNoNFsQoIZvwDqLK2R91z9sqtLob41gurHN+N
         gjDiHIc0wl5or4SIpD4WhStBgF5vd7JVGTJ5U3Qc4zIWGiZ1xJksbTptbpH03xwLeUwB
         qVKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798459233; x=1799064033;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uQQOYsLXd7/9USmnolq6HeFuVzJJ7B/SvcoY65O+WeM=;
        b=t8f/YRIOGZ7l1Ic5+1X16ey9v5t+hQNY3gEHYMOiw10srWMLel81CQNhI8GNQTWPEJ
         atxrcZjl6ALq4+ZDejrwrX85TU4RdRb1Xo6ryO4POkJWCqhUY1i2CRCYExEaH8u5FExb
         HS3EPDT14t5ZX4LIjx3QFXEz2+M3YqaK82KvoAM7nqaI1y+Z8L4/BRKoOKZjqLG2p0N3
         tYXFbCi4OtkYx/GozOAbo4a9zSD0rjZLu0S1kHDaMqiE0uWOqbMceY/kVfum49UKv07k
         FJJ1RtXJ+6OV+AtCwaVXB0dlt52BYmRwIJJSdZzJ2mKOHIfBuDhY9I+1CaSaeL+Q2uON
         hVhg==
X-Gm-Message-State: AB4q+uHgmS7PLrKp/vCmAJrageCVFjeGTwNKrQBoa5x5FI3Om5GZEXIn
	M3/V+l0t5CHl1S7o8sv3gMHJdugKI0DNkaVN1o3rKbt3ObjzZveL5XB8spwOvEip
X-Gm-Gg: AZFdTZctb9uIBRdo12b07dmQeKWf16kaXx6tIJvFHzXu8bPQXjBtrrV1HJAzchO3xpr
	C4KgdH2KUXMua3rIxqGOq1KsnlJ3xczsR+LkuupTK3QU078nZ9m79CthQ9DRyoQ5bYjM4H7ppWy
	3nIhY3iYUv2QY7MD7fBrn9tqeocGthkfII/4DTm6qBEqBQ4y1OQA5aC81NXPsgOUbF1Z/Il+t68
	rNLD0sSzsVzRKytqYeZj88c+w0vzOBgaaNA8wCazbf1MimNEIzyHtqjWBowH+pyy7jgE8eX2avT
	ggqh4JMTjLdhNUaS2hYa7XK0bQIW6aPyKazOr/7+xKWr+17LS1jdmFNGrdjW7+EkKhkEAiGRNWx
	DPdnEyx+zpcyXDVs4YJX9w7taZYDvZZ8lT92OvtvRXXmLyhcCiwqpEBf/i/Q3f+wIrCj5O+lKTZ
	U/Dhir5M6fEHqWvnNE2G8BVTN6cM0PoBuYODlQzQ08UMS36Fev5oLwdXw9r7+qOWgWj47wc53h8
	+vABfWl4HtdmEbqySO4vlmNNRZFt+va2m6lOQ2Yh2Yt5b3g1fTo0qf9H5EWxXtDXHgGf9ui0/w5
	JoOBA7eC0n4dM9pHEV5OihzE6A/3SsRbcMYILzachfaRNbB04cY=
X-Received: by 2002:a05:6000:18a7:b0:4f1:51f8:c48e with SMTP id ffacd0b85a97d-4f151f8c75cmr19319375f8f.14.1798459231987;
        Mon, 28 Dec 2026 04:00:31 -0800 (PST)
Received: from cachyos-x8664 ([79.117.201.6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13ea99db3sm35667860f8f.45.2026.12.28.04.00.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 04:00:31 -0800 (PST)
From: Josema <jomadeto@gmail.com>
To: linux-amlogic@lists.infradead.org
Subject: [PATCH 1/3] dt-bindings: vendor-prefixes: add Magicsee
Date: Mon, 28 Dec 2026 13:00:28 +0100
Message-ID: <20261228120030.816046-1-jomadeto@gmail.com>
X-Mailer: git-send-email 2.98.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_040035_701346_62B8F510 
X-CRM114-Status: UNSURE (   5.92  )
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
