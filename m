Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D49B606A335
	for <linux-amlogic@archiver.kernel.org>; Wed, 30 Dec 2026 08:23:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ged+ypgR;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AOIYPgk+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=0Xnm6+HZzxHNNHQp8+ojCyCbYy+syiljLkm9i1ip8vI=; b=ged+ypgRi6EuWmyl1Lxu3+i8uQ
	RGbnhaZ+JaB1CbJ9U0wHZaOvjzqUe/aklkyrPWE2rpd0N0yeA4NGYosnsY+MXrgQbUAqYbho6HLqS
	dpSWXzNhzUet5Z3YCqD/b9gVvqewYqYHc3VoeKhTzZ7AHp8+gBWdzv/Y/BLyPXsHCsIBPhYPNHCXy
	b2JAhQI0DhLDO7JvNEkHH76arX2Ewb8+oNvqedS1nI8Ayu5H5ag43pyec1mfsUas9ihrGPXG2UepH
	BmNVVLstCRDZz2E1fd7xquWbx8zB5eL6XLRFrzlRVAVgsysAEJDc9oyf0KTl25oMqFf2HhyTxiBTW
	NxOQ0nzw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xioyU-00000005CGA-0pW4;
	Wed, 30 Dec 2026 08:23:58 +0000
Received: from mail-wr1-x42b.google.com ([2a00:1450:4864:20::42b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xioyI-00000005C9c-3ibq
	for linux-amlogic@lists.infradead.org;
	Wed, 30 Dec 2026 08:23:48 +0000
Received: by mail-wr1-x42b.google.com with SMTP id ffacd0b85a97d-4efcbe2087dso4510430f8f.3
        for <linux-amlogic@lists.infradead.org>; Wed, 30 Dec 2026 00:23:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798619025; x=1799223825; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fXEHMYnwlitoQQV4bz6xwNbHOnxB3JrI0KmlUesZ0Uk=;
        b=AOIYPgk+9KrPx049D/N8PP29Q/oXkURFbNV7W1WLradg1amUFEEbZOCj5gdPnCHDPq
         CKS3qIHVaNBWxRlZwfJfngXhf3fhTmHFiBitvX5pgMQEwbWqB6CF/u4G6Hi2bTNuqz8G
         knGPNUv5fyV/t0ICIVB9vJPXMecJuKPPpmch8kAjDn8f/i7K3aNLz7fZQM+CVj9QDro/
         GUErQ+Lz07NGAI2rxJ1KOT//vL59nB2OD74YS5t35lw2rPROtIi4eXBmEicaakH4GF9V
         Ip2GP8KMAHiewEj/xXKDYqlaXyuzyUr29tRRfookP4Z5JDNQgHTouh7SyYuIsZyoykNO
         9A0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798619025; x=1799223825;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fXEHMYnwlitoQQV4bz6xwNbHOnxB3JrI0KmlUesZ0Uk=;
        b=ZIF+35yV49H/Gxa6k0xLK+U7mSLoM5IYSiTyAFchP0IdyOqwL1T1WCbbSCzcdG6zL/
         eZd70lihsjLXdnvHLY10vi1aBkfTmAqgXQ9lmBOobh2cVnv+JI0FGgMAqs2ygId8EBg+
         Sc5bJJxR2NooLWIX4tqm7haQZnCmS5TWG9TDqoyDF1zcxunSxNUpJrR9U9/d8zbYjibd
         QEWiaoh2jFDcbT09jEurBlWPuz5nBkUQdGkmTrtS5K077b5wg9rtwX8DsneSOvmr8KWR
         XBgLPSOiYCenHLDcIvZxrCOTsW1yVrcty8owp7ZdShK8eBmH/DwORF6mTeo29Scf1xx9
         QboQ==
X-Forwarded-Encrypted: i=1; AL+hErFy1IDnA/KT93Bm10weG8hfAyM8S8zM7VRNYtzeGbdvqAl+6kPivMcQ4CrAc3HXyJ+RwLVOrZOv9xpR9/gr@lists.infradead.org
X-Gm-Message-State: AB4q+uGCh35Ey8W+vUlA75xEGpS5YMXQQEnjy6uTnyYRrzbM0j6yLBJB
	nU0a6ZpCBDkDGowjcMUxq9nL8YtGjYK2k8y4FJEn/UrKQXXO9oWvweFY
X-Gm-Gg: AZFdTZeg7oQdc5NVnVbTbeEfC1Ba7VRWp7/njPrxCroY6o78eQf3oUck1LMxfXRweB3
	uGav0OIe5wajDNbhQB1yZ2czYSfjW6WOM5Hhu/wnsLW/QkDYEItFyOTO0j8XVZJSVnClJW9oWI0
	N00g68s9wDt9nDsJnsxJctTEIvm5yR2xpS3NLMD/XYwdJyhH1FSlX+wDX+DbjyjbjXf5epaCB3B
	NH5WBltROf1a4I9Qi7HugCmWuiUI5F6sKlKx9HbmN8v6uWGux1lXNg9SKyTd3aCyxWshkAuQHsn
	zsZLYm+ml+2VEZZmas3Gc7XvUBAgd8zOF1UwGUcjwFzITkHywR53esRAGuA4IXdJUdRoMQpKCn5
	mp/X23HZ9fDbcMORLUClYJpZPewVIIjEJB1ejX5sYsBMfi+dSMeUQvzY70UdLH1bhhRvPLp1rEx
	0rj1NLcSSXKT9jlP6J05+1D6MFexOWPJqApBduK6lg/H+5hAVBsaXhlrcVpGhSgKtPcfHsRxJs9
	oXYJRbbIfMd5UoUwclESFa9tM1wJoqC1FfPC0lcPFS/FvqIYMfbGxmBXOTxhFtI8f2Wnl43gYG6
	zUKNTk8iz8qLfC4/4WstVQCU9j+DiexYfvhtkKE9Lelgci+9
X-Received: by 2002:a5d:588d:0:b0:4ed:e0f1:11d8 with SMTP id ffacd0b85a97d-4effbcc1aabmr40235452f8f.27.1798619024929;
        Wed, 30 Dec 2026 00:23:44 -0800 (PST)
Received: from [127.0.1.1] ([79.117.201.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef09175d3asm73305677f8f.40.2026.12.30.00.23.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 00:23:44 -0800 (PST)
From: Josema <jomadeto@gmail.com>
Date: Wed, 30 Dec 2026 09:23:29 +0100
Subject: [PATCH v5 2/3] dt-bindings: arm: amlogic: add Magicsee C400 Plus
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261230-magicsee-c400-plus-v5-2-6e6472dd33ee@gmail.com>
References: <20261230-magicsee-c400-plus-v5-0-6e6472dd33ee@gmail.com>
In-Reply-To: <20261230-magicsee-c400-plus-v5-0-6e6472dd33ee@gmail.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Jerome Brunet <jbrunet@baylibre.com>, Kevin Hilman <khilman@baylibre.com>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 Josema <jomadeto@gmail.com>
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_002346_943707_A139B461 
X-CRM114-Status: UNSURE (   7.02  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.1 (-)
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
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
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
