Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F07D606A325
	for <linux-amlogic@archiver.kernel.org>; Sat, 12 Dec 2026 10:31:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=D00hQnmt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=+H0PWmVA+fa2tKHkM5P3oUbfhih5adrwY9tUX/2GMlM=; b=D00hQnmtbT8Dd2HEPPYxMjWxpq
	+E45lrRikAil5vE6+4vfnAypOG+og43A5F0C+oj7G8Dchrvm/2T7gdC2ip9d5CKj+R91DV+fgOt6J
	POu1t/ytAMUQMrKnZesh6IzoHWqORMNNgR54/J3hTGkzEUi8XYo6dmY6Zh1HhImMtmVtJ862UR8Ai
	bNhlxLnNAJlKoIR7svqgj3hL3LEA3h7UikqV3hE34yWsoS5G50WsKeEsmGeLJXXwA3x9+l49eWMAX
	iC3YVgp0qmMTfvGyHNns4Lx7hiFDG24cu+QWHafqNtR6+DYQ1eu669tgFpgvmG4lF7Gd6+7GbhDef
	vn1bc80g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcKO2-00000002qdB-0GQc;
	Sat, 12 Dec 2026 10:31:30 +0000
Received: from mail-wm1-f52.google.com ([209.85.128.52])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcKNf-00000002q9H-2Agt
	for linux-amlogic@lists.infradead.org;
	Sat, 12 Dec 2026 10:31:10 +0000
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso14556635e9.1
        for <linux-amlogic@lists.infradead.org>; Sat, 12 Dec 2026 02:31:07 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797071466; x=1797676266;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Gs/MgbM1SJtgy9oQWt07dKNf5OIHm9IRntWxOlqmLxA=;
        b=Rt+4tNwZ9MTRMCFL1hB3ZzrZsUqBTXZ0XdvOGwwdjEylx2QNvbig4rgWn2k5dxhO4n
         Pg/RuMDX3klIgtbSu1pKu+AC1tuO2yF4M5/5A27Y3SKxw9BYy1nSYmKY4+xFSKQ9g+tv
         hT5zHFNk665YY8SaWlqgp+Q/3lTIlpbqJ5x5VTYxsVjfqrCEkLnJfpV5n0LKpUI9LQ5D
         oOe4v5GXSuXRvU1q+6jOshfxJdYd6/8K/yznyJO2dQNaXZGW3pQB8lkRCazMhBJ9fk/y
         pA9fbtRt3DalVOBU8iyVWa7sVcl8IsOXwnw/GpgduYzklpVZzFucwaDJdRMc1bvdBEoO
         VScg==
X-Forwarded-Encrypted: i=1; AL+hErEapcdj+sMRHiKW1x1N7d0sXVucFmm31+mKu9JkBt14quw+M+PyI+/FlQa9O56Xkg87H/mgB47Us6enuYGp@lists.infradead.org
X-Gm-Message-State: APuU4Z/eB7DJnwzWKAqEU6JklZaTMpCM1TdRX1Y1HxyszT1gmfjB9dm1
	VdRneyeiucDpJjXsR2wGEuvNbiNJyZcHJ7d/WsX723cWb9ZkEAY7hXi9
X-Gm-Gg: AZFdTZchyQSYPGDN9qSIrkq011GLr1RY+hU+2xSja3tzncBo24kD10prLWj1xueOYMO
	ehkZiZePatLYfc+0otY11ppzeNwybh1IUXA0Ls/YD1+Rq19tZB9XtTporgw/UF+3jlbHAWSBVUd
	cSH70MLbsRFzfu8CpS3W9qvmiaVhS7GWErIZhhc87L3MOE8mhEGnZcwFmOzY9ngZAHMZX5PwWia
	Yjf78mU7NcN6+pDSWXgBbFxfs2GXI7eznQBVzIO0yY5WfjLZHpYTmGzvMK2jf5wiM1nbtQJbXLz
	+OM25pK3tLQzR72NdRaWqA7CRdSTZvp4qWh68hr00+L1RcyCK1+TtyDUGX27mV5cGXvci6d9vRk
	4FM3j8rfUKB/LIXizLUmWFjRtbiFiKQaHi5zuXh280QkMWE0I2mnYvS27XseZbucNqPvH88LKQD
	rcf3ZpRfLX+eQr7dJ+VsCaMaJVvuY+qYY2us31/bNExtaYl8g6Np+72ZkgwWHOlMpxuhO7zyRS4
	oHlXudpO0Ca8oJgoBkOqRJMvienPKHi9i+qUiADhbOqCFbSu3gLVn4FmSrr4TDKrGmu1AUhDwF2
	DAAkn5tRfkO4geTBIb+KZYUvlHrLnv0mXJaM04ZmM9AHpSKa1L1rP4eZ5AIYTl4x9K5nEi4wF57
	aw/B/lDMGCdL3lF3FSuMF8iV1
X-Received: by 2002:a05:600c:4e8f:b0:49f:e8bf:8f9b with SMTP id 5b1f17b1804b1-4bc34ce126amr23453745e9.4.1797071465827;
        Sat, 12 Dec 2026 02:31:05 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc30be4985sm26842455e9.4.2026.12.12.02.31.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:31:05 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Vinod Koul <vkoul@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Mathias Nyman <mathias.nyman@intel.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 7/9] dt-bindings: phy: amlogic,g12a-usb3-pcie-phy: add the T7 compatible
Date: Sat, 12 Dec 2026 10:30:53 +0000
Message-ID: <20261212103055.170862-8-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212103055.170862-1-tanure@linux.com>
References: <20261212103055.170862-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_023108_634612_3B695207 
X-CRM114-Status: GOOD (  10.19  )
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The Amlogic T7 has the G12A USB3 + PCIe combo PHY, but it is not
described, so its USB ports cannot run at SuperSpeed.

The T7 PHY needs different settings, so it needs its own compatible. It
also has a second reset, for its register interface. Its USB 3 lane is
tuned through USB control registers outside the PHY range, so it takes
them as a second register range.

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 .../phy/amlogic,g12a-usb3-pcie-phy.yaml       | 46 ++++++++++++++++++-
 1 file changed, 44 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/phy/amlogic,g12a-usb3-pcie-phy.yaml b/Documentation/devicetree/bindings/phy/amlogic,g12a-usb3-pcie-phy.yaml
index 1a5a12adb72b..63ac68fe0efe 100644
--- a/Documentation/devicetree/bindings/phy/amlogic,g12a-usb3-pcie-phy.yaml
+++ b/Documentation/devicetree/bindings/phy/amlogic,g12a-usb3-pcie-phy.yaml
@@ -14,9 +14,13 @@ properties:
   compatible:
     enum:
       - amlogic,g12a-usb3-pcie-phy
+      - amlogic,t7-usb3-pcie-phy
 
   reg:
-    maxItems: 1
+    minItems: 1
+    items:
+      - description: PHY registers
+      - description: USB control registers
 
   clocks:
     maxItems: 1
@@ -26,11 +30,16 @@ properties:
       - const: ref_clk
 
   resets:
-    maxItems: 1
+    minItems: 1
+    items:
+      - description: PHY reset
+      - description: PHY register interface reset
 
   reset-names:
+    minItems: 1
     items:
       - const: phy
+      - const: apb
 
   "#phy-cells":
     const: 1
@@ -49,6 +58,29 @@ required:
   - reset-names
   - "#phy-cells"
 
+allOf:
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: amlogic,t7-usb3-pcie-phy
+    then:
+      properties:
+        reg:
+          minItems: 2
+        resets:
+          minItems: 2
+        reset-names:
+          minItems: 2
+    else:
+      properties:
+        reg:
+          maxItems: 1
+        resets:
+          maxItems: 1
+        reset-names:
+          maxItems: 1
+
 additionalProperties: false
 
 examples:
@@ -62,3 +94,13 @@ examples:
           reset-names = "phy";
           #phy-cells = <1>;
     };
+  - |
+    phy@62000 {
+          compatible = "amlogic,t7-usb3-pcie-phy";
+          reg = <0x62000 0x2000>, <0x3a080 0x20>;
+          clocks = <&ref_clk>;
+          clock-names = "ref_clk";
+          resets = <&phy_reset>, <&apb_reset>;
+          reset-names = "phy", "apb";
+          #phy-cells = <1>;
+    };
-- 
2.56.1


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
