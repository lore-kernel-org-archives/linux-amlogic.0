Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A192E606A31F
	for <linux-amlogic@archiver.kernel.org>; Mon, 28 Dec 2026 12:00:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NIqq081n;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=faZ71tdG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:To:From:Reply-To:Cc:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=77EUpSkf/OnAazax27sX5cEr7Z/qknRAZM4XpLS2YFA=; b=NIqq081nucidXPubVoaoM//tD0
	J9o5epRot2FTylsASroFEyYyXsDWNVKdjRy79xDbppghTPuOpgsq75jvCN5vA+ntrFbSR7u9/Voln
	o/y2/OfStBAQ21d0sj4Q4GdGL6F5lAFw2c9GvlOxZHft9J5dBOYGjIqS8/3CxGZzBNO1Jm6Xoqxz4
	p1QFIA9XegPRxiV1SyKOjGa2t1QToIprvaPLbB1jpjWYeIAccBRlJtRwegs1HLj3Mgp1n9hjzuRRa
	npQpuTKUqupW8VaOMzSGBHIZlhSxK1ERSwlTfKvZJc2qYHP4AbFHPq8D84z202eXVy8dIAfIRssSz
	LFwMkFDg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi9P4-000000029yv-2HG0;
	Mon, 28 Dec 2026 12:00:38 +0000
Received: from mail-wr1-x42c.google.com ([2a00:1450:4864:20::42c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi9P1-000000029xO-2f5y
	for linux-amlogic@lists.infradead.org;
	Mon, 28 Dec 2026 12:00:37 +0000
Received: by mail-wr1-x42c.google.com with SMTP id ffacd0b85a97d-4efdb556955so2834194f8f.3
        for <linux-amlogic@lists.infradead.org>; Mon, 28 Dec 2026 04:00:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798459233; x=1799064033; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Do62masxjRMMDyNrxEApS+Ov1gK0+ep25TFuI7X7/Z0=;
        b=faZ71tdG+W2T+yLTGtG2TRjh+6wY1+LwzAjLJ8DYcenQTJMAj0rYuonfrA92XAYMIU
         SWz/rDSIYhJcAY8jJNlOYO/k9ziYy8AnjsFDvYtd3YUx/LWTlN33U8bxfAQz0sJOEE2Z
         s8YBBfmI144Qt64ccAQH4rbMldtFcPPLUYlQWwkEdAr8wS+odvh2LGL2SvTzWRzlKEij
         7bRqwW4chJOeV2/nVE10ylksuZhVbi/KRyHQCwdJWf/L49iCQ4YXMbkBj6XMNv9IFUMJ
         O3NllS5SLD9eK+SYnJlsFAuoAzDo1Ddgwt5NsjPR6tlYpzXKZIqo/a/I0jHok9/0YfEg
         nIMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798459233; x=1799064033;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Do62masxjRMMDyNrxEApS+Ov1gK0+ep25TFuI7X7/Z0=;
        b=1/o5gO+UbE4mNsZqaZ8XqR1hL8keoa0dUSNXb440Kyx8SvVdKaitm8I2BuIHkCzELz
         yBuEx6w+s4qRJbj2RxsFiPv0GGbGHtYt6NHYuHc5lNEZTTEPjuj4IgHyARAdJvmv31D7
         oiw0JhLJ5KZD6fYf8KA9d/Y5Rgx+D+PB6ZwRup7IEIQ2t8FSYSmN8Ia/zL38BuNtmwAw
         RnE4E5K7iZB0KsBJPIPNa1GTkYFHnAkyHpiIU5k9Do1CZ1gnNF8gYqEBnPKz+c3rOz+A
         aGFD3Lge9r4jM1VkpVEJ/cz+amnENy8FhUP2JiUB98Yb1PVheLiwogpVsplFXAdBtE/+
         RztA==
X-Gm-Message-State: AB4q+uGcBXhztzDsRw674n6kDCb/efJUHZaHAHw4kwFhQJRQ7VQDaEQq
	w0mZ2a1V4cjgE7+Zo5x+Y+7cpDqvQ3KiPBaSfRJP7odheQk3RfZ8/Ha5baUpL3Mb
X-Gm-Gg: AZFdTZeaC4GB8WQLTZvGUgC/bR/TdNrlBlrEIpEQgrofKz4kv1t4WUQA2GC5x+9u7tq
	/0Z6QJEBAnYp+OZ8ZDmk9+W7t/dCGpzwOBujKzPgpuBMv5Vbo8duoEgzcj55QYUOx540kNSbb4c
	yTDmTB2ST2NV2DHEiUOkMuDswI62RROloRNEwfN0s4BiSYEClyq+sEFc8oIBUiLeoh5YpegZH6p
	LXpeR2nWPqFPHqotugNPa8cj5oIHIcl5Z2mT9SgSclpOgcebZtTklkLxmuvLOJ6eE6ArwvCCn2C
	NmvtvstIZiwVH0+dXbrMP7vaFsAPduGiQ63ct96gd2SyIG+cpUBgpK+lyDi3+H2SsO2CNHUZce5
	6IH4K38jDSFYWmY5mdZ2Q2lTOvNa/VbUZy+lZIMWNVf3n5i9S1MuR37jEouWi5GCXvcQJt8mT2n
	OBAUKpla6ExFb4lctw77qTrqS7Ul3hbZdkVaiGYs+BPhF0VBOwNqgva47DqcDbmTVhMZtP0Jn2G
	1LbRbTixTF/oL5Ctt1vQZryazwXTr4+JlQNVK32nyIbck6w6iezd2HvGw0EFlSFAsAvVbmO3l68
	iIQKBsH9wwQg8hlkH2+kKbbnWVmVShPvW1J5DRCKs1qv8fLY+CM=
X-Received: by 2002:a05:6000:1889:b0:4a6:60b2:afed with SMTP id ffacd0b85a97d-4f0066a8a8amr30885438f8f.11.1798459233248;
        Mon, 28 Dec 2026 04:00:33 -0800 (PST)
Received: from cachyos-x8664 ([79.117.201.6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13ea99db3sm35667860f8f.45.2026.12.28.04.00.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 04:00:32 -0800 (PST)
From: Josema <jomadeto@gmail.com>
To: linux-amlogic@lists.infradead.org
Subject: [PATCH 2/3] dt-bindings: arm: amlogic: add Magicsee C400 Plus bindings
Date: Mon, 28 Dec 2026 13:00:29 +0100
Message-ID: <20261228120030.816046-2-jomadeto@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261228120030.816046-1-jomadeto@gmail.com>
References: <20261228120030.816046-1-jomadeto@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_040035_700150_CE51D75F 
X-CRM114-Status: UNSURE (   6.77  )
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

Add the board compatible for the Magicsee C400 Plus, an Amlogic S912
(GXM) based TV box.

Signed-off-by: Josema <jomadeto@gmail.com>
---
 Documentation/devicetree/bindings/arm/amlogic.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/arm/amlogic.yaml b/Documentation/devicetree/bindings/arm/amlogic.yaml
index 3c732230bfa1..5e734be14b45 100644
--- a/Documentation/devicetree/bindings/arm/amlogic.yaml
+++ b/Documentation/devicetree/bindings/arm/amlogic.yaml
@@ -133,6 +133,7 @@ properties:
               - khadas,vim2
               - kingnovel,r-box-pro
               - libretech,aml-s912-pc
+              - magicsee,c400-plus
               - minix,neo-u9h
               - nexbox,a1
               - oranth,tx9-pro
-- 
2.98.0


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
