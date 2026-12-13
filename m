Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B03AF606A31D
	for <linux-amlogic@archiver.kernel.org>; Sun, 13 Dec 2026 11:25:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CfMD71lJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=+H0PWmVA+fa2tKHkM5P3oUbfhih5adrwY9tUX/2GMlM=; b=CfMD71lJob0K48b01r2WJ+6POT
	IrwTPmvlbMRsxbsMETrOUJVH8PUmM3y3duuHjtYIG8mySiJRoNfubyvZ/Kj32oZ6hxkOO3eGwsIUw
	rvoWT9kgSZL0L7jkbnDjcwG1r8ZgKjzl9H3DYza1JuooovKBmbT4UyfJhpoA+nV7Uq9dOw1/TY1Dd
	fui6GNhTQm+DNBvsXxkDzqLEIWSMwX9G6AMJBoHxVJ204N6cjZJ47R5hHlqvgpPvaxdJTktwJoKy/
	y4TLF452ryXQ9/OxWNxswRKsBoqt/Y12xODIogEc/aAWyLEHhfZr0UmHLXwlV6IS/t0QSuBN9I6Ma
	qQ2zgKpw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xchiB-00000004hIb-1gMU;
	Sun, 13 Dec 2026 11:25:51 +0000
Received: from mail-wr1-f53.google.com ([209.85.221.53])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xchhf-00000004gY2-15B2
	for linux-amlogic@lists.infradead.org;
	Sun, 13 Dec 2026 11:25:22 +0000
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4a42b34e930so1697343f8f.2
        for <linux-amlogic@lists.infradead.org>; Sun, 13 Dec 2026 03:25:18 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161117; x=1797765917;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Gs/MgbM1SJtgy9oQWt07dKNf5OIHm9IRntWxOlqmLxA=;
        b=xm0toTYMeWaATkVaw1JdErXwmZG9c8BOC1lPAV6ujq/gvDbkbQQbBzg3siWhMN6TMN
         yOm3N2T2VhbB8dQHzaKM95fISpxAQzhyHxfDAVWYh9xVykghp8xUKhYsSds6vQYNClsU
         ZjuxL43uFtQIu3qV8Dpk8cSwf2acBkCmZ3aVgOoP1XlKhkahpGa3pOmzLjHf7XXw6Eax
         GdUxN94Iycnq6hJvy74Kr3hGCFE79y6wjdUqXMPVi+Wy7GTiVQXYwtFUNSSIxGna87ek
         nnKftzOp2wMu6RLhjKowKQEZPp9tUyzxgD+qIvMpEPoh6wYIRThcLhQkxstTuQhESoo8
         IrZg==
X-Forwarded-Encrypted: i=1; AL+hErFxMhdo5l45nsrlWZA3vTdZLzwF6hd84e5ivR24iSaVfS7J9hwhytl/ZvgPlTNYHRlWt282CBEWXUxRM9XP@lists.infradead.org
X-Gm-Message-State: AB4q+uGZyPkHxwhA+Dxu6z16WapvdJu1n8aXFGlHjUFIvZOH3YE79aJs
	26NsXg8XFuq++sNnpuauGdrQSeGap3PbXk1tF050jeppVDbtfE7fdPmp
X-Gm-Gg: AZFdTZdpHV7gW4oa856t+SP5xb4w3cvaOKz4CYEqnifr+ttCqku91LAOG6bNEYJWyv/
	Md3yNaZHAikLyL0wzBvpb2eeGiKR4njLBKixwvhu5RWfzneE7ANReFylxLgLuQ5T2f1zwL7HJKd
	6CW+cwC4j/OYuFgtTuzXGtGrlGy7qKB6S9li0xRDdLZoe8GwdsP7NDPUvjH7t5bheiQB5hdRU8n
	mvELTT8UYaRbRqzGPUlKTIxdCLX5u7OWC+AgeA+f+puOnEwWHeCkkMzldGXHJMXVnbnDxZMJjlf
	ONvinr2R60PmI7TCiPg67Zvdpi72l0UgCER9iI7EasNL+yqqVV1US+Up/AYcJecHfcb47lNdCG1
	c4EkpYLHoT9FB6J4E9OENKv5LqkS1v/iqEB1Hx1Sy5g3HsXAAcG1giV0FsdDQ+9vn2C5OHGd680
	wnyU7kSrR8F6WLe10pfgv1bmSrxqdCT6wsBGM88vo5a9FuOflPlFC/uN/FYwjlVXpBlAnnSoPAa
	AXSj6UgORHbTN8bc7o5l/O+pj/VqoD2q3e9BVzpgNauEvh/FCxM0Iu6gwga9YDOf61TOEvUiLpa
	zawb5zqxCd1NTScGknXgKqKcp5smN8vdfe36ikcknJgLaSa4P+P+beeoNvr3/+eCA/GA550n0yn
	iPpszJmRxh6t24VmyVI0R0j4r
X-Received: by 2002:a5d:5e90:0:b0:4a5:ba8b:e00e with SMTP id ffacd0b85a97d-4e4e6d753a7mr6179558f8f.45.1797161117117;
        Sun, 13 Dec 2026 03:25:17 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c2093d2sm3651464f8f.14.2026.12.13.03.25.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:25:16 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Vinod Koul <vkoul@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Mathias Nyman <mathias.nyman@intel.com>,
	Stephen Boyd <sboyd@kernel.org>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 07/10] dt-bindings: phy: amlogic,g12a-usb3-pcie-phy: add the T7 compatible
Date: Sun, 13 Dec 2026 11:25:06 +0000
Message-ID: <20261213112510.961141-8-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213112510.961141-1-tanure@linux.com>
References: <20261213112510.961141-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_032519_413581_1ABA759A 
X-CRM114-Status: GOOD (  10.12  )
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
