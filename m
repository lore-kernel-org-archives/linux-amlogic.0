Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9445C606A686
	for <linux-amlogic@archiver.kernel.org>; Mon, 28 Dec 2026 12:58:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fdkVd4qE;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iW+QQsyk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:To
	:From:Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=SE6CN3uHjq2pdCl8q6+Au59ddonIWcYQpyUhr1ocvhs=; b=fdkVd4qE/AgVfqZ5/jDckUKPoc
	ZZvyUT1vhltwNxLaFOhP1NWfabTAKqOWf3cDPOkCiqmqOGiFFrh0fNtpVqKSwZlKpAu6UxJtaAgW5
	iEZsmsWIX8w1Cz/pIN87sZh+T9ezysK9gRXL5H87c9yeb6ZIYOZqA+EMrYMs9COdkwXGULOHQcbcJ
	7yQNG1Pftc3WraiiioSRtniDrIr9/dU+r1OP59m1NYTDD8i/Z+at4tjJwDg+EjJ/Fl2KR028hpSmN
	znrKIcnDksThSewPpHGbDYucsZFHifFKQEG5bWj69rkerrwLxMkUyWNhtDgiVu+KZwWhqZq08z+UR
	tZxTdKvA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiAJI-00000002GV2-1MPS;
	Mon, 28 Dec 2026 12:58:44 +0000
Received: from mail-wr1-x433.google.com ([2a00:1450:4864:20::433])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiAJF-00000002GTZ-28uj
	for linux-amlogic@lists.infradead.org;
	Mon, 28 Dec 2026 12:58:42 +0000
Received: by mail-wr1-x433.google.com with SMTP id ffacd0b85a97d-4f15e363f36so1754686f8f.2
        for <linux-amlogic@lists.infradead.org>; Mon, 28 Dec 2026 04:58:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798462719; x=1799067519; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=s1vBWJeS13w6TPT+YA8ZWwrKZDfWftmb7VM0tdfMb+0=;
        b=iW+QQsykyY3kA/a1njuHypcGs6C6qyUIY8inHtuF+gttpyWFgO+Xdpxku9yOhc5eiE
         Qmpar3ftFnTadSzw0UNsDjd9FKFl0NkPMMPOYbwtGAlpjFIT4xpyBEkunH8ffu9OXVGE
         CQkEhPruTZxBoklXGoLPjjkTRN3igjxlwBLoqNr3diP2knFjMl/UZnQ+ALnRWoO2hFxQ
         EHcjs/N4a7jgn2uE8o5dDzx5zqYaMon52VdtvmycyQUc/cpvWbVC6VTU+ZP+NLkO4tNT
         CXYMdlr6ssbUd8AQPSsY9pqaetE9PtMNU7wmWnTpjFl2oM/rFD0c7Jqq8f1cgcpbjD6k
         VD6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798462719; x=1799067519;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=s1vBWJeS13w6TPT+YA8ZWwrKZDfWftmb7VM0tdfMb+0=;
        b=DOsft46WjLvPBcY4m46FzKJMDYmmkmokcWSuhnpeBThLruo1oDndIO4P9Pa7R/zx8/
         CU+9ooiJvJlifnokaQeIzcJl1k1dA9psnPPCuWo/VrKDR6kon2S7SBHb8oSKd6FTsCLp
         r+8hqucvOPdRdskUaDng41ahVgH7hxypgHnesKz2Fx2veAOZtVHztagP3tZNVzbcfLMV
         2vjtvBsHsiZw45+4L1/7yz96Iqa8zYeXuey63DVD78VBW7lXxNTOq6N4IVYbIwFC+z3q
         HhOYmTZZPxqoOV5PrJPOkziugxT5XlmeRmN6GJfy3f59yPjl7d55SnDFZqM1DbkDbXFC
         JAGg==
X-Gm-Message-State: AB4q+uE9/9yBOMPxkxcmMyXik7Frw1W+pY79R6R7R+ehVqVdsSfxlbBf
	qwIQc2UUQxFF/ZXhQqm4LGdnrskhJXna0GSxgVDkvDaO0MfCR+EOXmPN5Ctm9N3H
X-Gm-Gg: AZFdTZfaK8cFwJbEDFSajOn2iLm5dXUeJVhIX76EbMiq8VeMWJqVdWWfd7TuNL7iAjN
	CcSd8jXoVmWdvoZMOaOInOHLUKZddR83mNY6q3fnyeqZUVNBUnVzXH287kDv24IPuRE7xKowqKb
	+eVKi+uFu6/j7TBR5gOKp7WLqLcJCJkAb/U4elIcIt01uxowAFPouNrLEHjOWKEjP7ka4IjVGCh
	LfxWcVmns+b1TIB+yBP/qc5VOJcOFqyPJapD+CC/zj+KkzrnD8o4C5hs650zIDp83eBjpQKwQdt
	hoyzRVhE/6rhy4MD12fJ+97GuAxHFE6Cn3bo3BZAh25OKSOm2X0X6cWxPVl9MkqMLtBXfn3h7IT
	URKXFJrzQaeEUlLYnGlK5QnlHtKTerjn9KgI6fllxH31IRMpxGhrhNjd86h4JqnEIfPQjt1LYSu
	XZYd7FrM/Dc4Omw47RSGntWTPQYo+PHcqJIOobNBfxZ8DgwPzJpDooQ3SZG4b1Pw+xPaQpCKxG/
	Kdsk7ZNTQYn2Jj57/VmwyWcSytMqnpXzEa+T/3s+ruBxHY6/E4XXHPPhD46Bc5QIZQ9c1WQmq93
	ueWRXu5j7VLFMQWgHOfdWWMXEjnbNtzGN6PCe6oiVAgL8fgw/rc=
X-Received: by 2002:a05:6000:5c8:b0:4f0:fb6f:b41e with SMTP id ffacd0b85a97d-4f0fb6fb984mr32289361f8f.37.1798462719476;
        Mon, 28 Dec 2026 04:58:39 -0800 (PST)
Received: from cachyos-x8664 ([79.117.201.6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef1efc1999sm63306631f8f.53.2026.12.28.04.58.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 04:58:38 -0800 (PST)
From: Josema <jomadeto@gmail.com>
To: linux-amlogic@lists.infradead.org
Subject: [PATCH v3 1/3] dt-bindings: vendor-prefixes: add Magicsee
Date: Mon, 28 Dec 2026 13:58:35 +0100
Message-ID: <20261228125837.897791-1-jomadeto@gmail.com>
X-Mailer: git-send-email 2.98.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_045841_553009_65E814AF 
X-CRM114-Status: UNSURE (   6.54  )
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
Changes in v3:
- Drop the sd_emmc_a override, redundant in mainline (q20x base
  already defaults to 50 MHz; the 100 MHz comes from an Armbian/
  LibreELEC kernel patch not present upstream).
- Fix the [PATCH v2] subject prefix that git send-email did not apply.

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
