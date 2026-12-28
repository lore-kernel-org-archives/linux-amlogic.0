Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00073606A31F
	for <linux-amlogic@archiver.kernel.org>; Mon, 28 Dec 2026 12:24:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3GgNOwj/;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zE3/XJb7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:To
	:From:Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=k6ha5zg0q164hDvJAX79zvupunK5bsyV5dlK8bcZfbs=; b=3GgNOwj/5VYMSiZ5NMPScpeUf9
	YvGLQnyAbqGl00IrnbB2oa8r368qITIhSqPmNT/3uCPo8G0jIwg1NxZQVnflqNnKTPDAHerYDtdWm
	mWVXcHvpkT0KMVQRVmCxgjT13EZ9N/IQwoIH1+ozS1mRfYxPyxdAwzWnp6avb2PwmNfTjBhzQALwc
	VBtZq9vy3DtsLgHxbrIom8BP7qM9lYXcBH2M8r4qEEPNBpwEDLN6TZxPShdELP+CIzR35ymJcr3hD
	Dv1HqVIo/nJrT8kHWjSdfWChHPq7uC3E+L2dUALy4fQimXhOPJbr4+Vwpv9gpEkdKGHuDH1VONvd6
	w9VdaHow==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi9mJ-00000002C7h-3jC0;
	Mon, 28 Dec 2026 12:24:39 +0000
Received: from mail-wr1-x431.google.com ([2a00:1450:4864:20::431])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi9mH-00000002C6j-1rSe
	for linux-amlogic@lists.infradead.org;
	Mon, 28 Dec 2026 12:24:38 +0000
Received: by mail-wr1-x431.google.com with SMTP id ffacd0b85a97d-4ef523ef9aeso4846388f8f.1
        for <linux-amlogic@lists.infradead.org>; Mon, 28 Dec 2026 04:24:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798460675; x=1799065475; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=uQQOYsLXd7/9USmnolq6HeFuVzJJ7B/SvcoY65O+WeM=;
        b=zE3/XJb7pXL5HdHB/kQy6lO61nLlKMyaAycUVIGPQx++82GPxNFCPjjG6hlzbHYp+W
         0Rmip4DNUR/1AXM9r9xduK4jAvhaPgk0GJzjv9vsZaoy4/ISmGIazUPe+6d9EaFGvAXa
         voDwhvvTcV82jb8lktvecnb2vGIhvESIm+fPNKNOQ1Is2VS+wGhdhExiWNJbpCBtwuIN
         i3ZE7WwImH4hTAOirPAgqtbPtxZLu6m0CQX23kbghPLmjaHqbno6Ot1wMbX0kHZ+RyEi
         RPvVak39crK+miMoow4y4jjTiGcqKYr4vPJOXUFBLL60etHVmW0YLJgwb3aXMloAzJGn
         uCdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798460675; x=1799065475;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uQQOYsLXd7/9USmnolq6HeFuVzJJ7B/SvcoY65O+WeM=;
        b=AAMI842MeZ42R5ZEvlKr1RKEq2haDAM/1cqmmbMAoMBydYWlwcywA0TFac/qo+rxvW
         L8hHXen3TZk3LvYLdG+grcpeIsJIVwfG/n6W63MDJ8nA9SxKLJi9rAh05TLhpp+KV6gE
         zdNAqinXlgwW0AF/28yYWgnXzMWr7ykTa4eL+gcPJ2b0aayMM0ac16Mg/vwV1LCj2F0R
         GTlR5ew6Ww0quyC295QlsgCdcLULNIDqx8L84uVV6qBC+yBfqG6fUYcUVVs+I04nT53B
         3RY2aLa3GYVyHI0tF9slk1DNpaKyOkgI8Epk+52r5Dt5ENlhShJstR5FJyFAxVEWfB91
         Q3LQ==
X-Gm-Message-State: AB4q+uG35Ry5Gvnl4UPj7Cb662ep8cSLm9zbsISOIh5QGFa2mgYXpsVD
	GrJT8zst4VMx4X9HaUTS+/RyOlcRteWQrwRCNqKG1IUzt6z+0vuercZyE0tcvxRw
X-Gm-Gg: AZFdTZcKx9Y4lKQxhGu3VR9WBsVEwmOPIRjnXsIogBZV+56MHf5FtAcymHnWmlVvCU2
	vsLytcGVLZc1z8sFxlrjA32koCiUGTZMOFZvwaUJBjR8BikiAYyoryP2Fd0hXtFHBqc9FfWBe/g
	tOcAcl/2IV0fiK2gtuXGG/qRwfzasJanlJaZgzoTWHmCX5osPsGQAa6c7rFqj3H+Ig2QnrIadSK
	EhEM6RV4Fxjzbh/JROHtvNB5HS1xttNy0eSwCs7oSYyYCsSx2y3UVT8+AbX1Cikqi4bzzt4iOy6
	gQbpPvRWj0kEWCzJQlwOL4xQ0xxi8bO6aQNMeii5bR7Olkt3yNq8kXQ0IGP5UMosEYHEYcCwkWQ
	KRhrm3QZC2tdxCa5Q5IXJypAvVHn3WQd4IVN2WaKgfrSAXaC8eX7284EcidC8ydEgZYZi9rpxrs
	6gl6q9jWn8SAH1jnbj6/8npabhOU1Sq5Hdj5SX9bCyahs1hJ2tgwq3o5AOva18OTSMKMqM5dBKy
	mHixskAANjEIAWO6W9VoIBR5mmr4z5SFEVDGFXG8QsaAZlz64FQxvqGD0soutxfa02dPTjUF8ss
	J/UttljbDILkg8hOhza8AFLGVUnX1q9dnf4qW/YNMe6rdB14/k8=
X-Received: by 2002:a05:6000:24c4:b0:4f1:4ee7:4309 with SMTP id ffacd0b85a97d-4f14ee74342mr21719886f8f.3.1798460675364;
        Mon, 28 Dec 2026 04:24:35 -0800 (PST)
Received: from cachyos-x8664 ([79.117.201.6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee238c2f9sm59986904f8f.57.2026.12.28.04.24.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 04:24:34 -0800 (PST)
From: Josema <jomadeto@gmail.com>
To: linux-amlogic@lists.infradead.org
Subject: [PATCH 1/3] dt-bindings: vendor-prefixes: add Magicsee
Date: Mon, 28 Dec 2026 13:24:31 +0100
Message-ID: <20261228122433.895908-1-jomadeto@gmail.com>
X-Mailer: git-send-email 2.98.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_042437_521547_3297AD65 
X-CRM114-Status: UNSURE (   5.84  )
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
