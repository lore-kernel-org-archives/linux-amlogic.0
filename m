Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D6DF606A32F
	for <linux-amlogic@archiver.kernel.org>; Sat, 12 Dec 2026 10:31:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rbFfihWZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=FrA4K4xRGvDB5lWYsdddQH33vAK+SCIfuRurIdAFuOI=; b=rbFfihWZ5HMx9K0XIxkMryxzdx
	ftxQoCZu/KfZvmwSvt62h9pfKWVyVpdspGoUeuhKAnacgj5aBZOrrQyjQ3sx562Ths59K1W5+ismn
	tsGi0G/zIeDPaBABrdal09KrWK8TIcopZZMOFazr0DNgI4X7nT+raQKDCv0ZAN+DT+VW3qIyLRPIx
	3NRGmttrlbyYcoqgvT519cIaQG6BWs335bLvwDF3Xp2pF9dtt9rJhNCovans64F7X8sUixvMI8Jx/
	ImsqdUnqUH7tLTwYKEvn57nz4Gqbt9LuuEmaBtvjdgFam7EqDCRDzh1S0Bi503RGPjE5mD3GRtSjE
	HVrhsAqA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcKNo-00000002qMB-0Nhl;
	Sat, 12 Dec 2026 10:31:16 +0000
Received: from mail-wm1-f49.google.com ([209.85.128.49])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcKNb-00000002q6v-0YOH
	for linux-amlogic@lists.infradead.org;
	Sat, 12 Dec 2026 10:31:04 +0000
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bc368896a1so1385115e9.0
        for <linux-amlogic@lists.infradead.org>; Sat, 12 Dec 2026 02:31:02 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797071461; x=1797676261;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FpAlRBMRDKSRi0uz7D/mc6epSaVKTXJzb+zYJVd1eiQ=;
        b=uJARv9Qrl48ifIj4mW6Ye5Ua/yB6pOG0GkjaJate9OuKGq3GnGLiNmQ27XMbxwxuTW
         CL1yAE9thKLsJbPrYmxFRcagd4NPNmQ4P0Bog0dNVpGZqzZGHHpr8DkfZcPMOvah7EFE
         iWtFMq1imoJtRwBL6T4xh5B35e5aLM9NWoIzjwcsfaKWWBQNDcaZfYpq3c1tnv4gRvyl
         A7T6b4Y9LJp3upf6hVrsZdFlkuML8ObMUb1LnkXaEIwve+Aztxa0XlM5OgrPLtbrT/EE
         vL9k/ymfeIOt2KX5LXSSSJQcXk4eq8hdB5CnK5/UJn5QOs/Rp2ETXzEO3L0gqH3SMzwX
         zQTQ==
X-Forwarded-Encrypted: i=1; AL+hErHLx0jqcnQFRArWiqCLH7otPVpFgDk2xu2q04QsndzEyynAdSmhKFKvgxxeRmEUvw5MRg1xvWpI+pXo65iJ@lists.infradead.org
X-Gm-Message-State: APuU4Z+N14Zr2jhivZTkJ8Vox6mZ6dxG9se16Z20iGxmVhTCB9jfMEAU
	ZqORIvqpgaDoV6r0Sm53HC3NZPKlOqC8X+USja3DSeaSdRMhnTbr036k
X-Gm-Gg: AZFdTZcAcggGMacsEea96in90cQ+VJSQ0rhwWxlWpWBW3o7jR4G0wrboSx6h/BFw8Kv
	fedcITrlWXFVv8aW8s/2GBuU1iT50mV2EfBSV5CcKjWKSQ9DGRd4uW/WEpaITd1trYGnOrgG94i
	AvAVl9DjPTyHHR52yNA7XZAhzaOYFHIX8Z0GkgmpOWYCFQecZJSd2TNWa70LPCraVgLEydmpZzW
	bzfWdV1xjzy/Y3kYZTYuZ6MRbJfvOKb2wdEVEyTXM0RLgDkeygXCi/uCc5y8gMjl/m5GA+3V7Ur
	mExcvRqivFr14UZeg8Vfrv2Gb9EpDx4YuXDbGerv7jEkgdOPCpSLYpr2dC/fxJpkWputTCxB+k1
	1Rovm6Bjt2Ls+Ba1i3GmBc39oofG42VCKkN21xfo3gUDDwpoAu9P42MyjQTq8O02myGdDOp5hpf
	AqPiNGNr9ANMWDaCr7ZHa6Ap+wa55ZE6DwzxkcD00GuwJcpkGf74krpvkQ/ESr4b9U+Gn6x0ere
	KC3GW0ZhNKDQB+Ru87Wk/pCacxw+ufBOpdsmJrrvfx6Ear1bwKzk2BZH4Te7wk8eoodBOYlbDeF
	lP07zgjTa848dvwV87OaytFGxpFH9Gdh1BKDNZlTUEUAfko/wpmxK5jv9w41k8tR+9CQKN9aKsU
	VhK7Mp2FU+Zxj+I/O89y8C0X9
X-Received: by 2002:a05:600c:1d0f:b0:4bb:76d9:f81a with SMTP id 5b1f17b1804b1-4bc34d69683mr20398195e9.34.1797071461418;
        Sat, 12 Dec 2026 02:31:01 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc30be4985sm26842455e9.4.2026.12.12.02.30.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:31:01 -0800 (PST)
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
Subject: [PATCH v2 3/9] dt-bindings: usb: add the Amlogic T7 USB controller
Date: Sat, 12 Dec 2026 10:30:49 +0000
Message-ID: <20261212103055.170862-4-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212103055.170862-1-tanure@linux.com>
References: <20261212103055.170862-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_023103_288382_DF9B21E9 
X-CRM114-Status: GOOD (  11.86  )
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

The Amlogic T7 has two USB controllers that are not described. Each one
can be a USB host or a USB device. In the host role it is an xHCI that
cannot use addresses above 4GB, although it reports that it can. The
driver must know this, so the controller needs its own compatible.

The binding allows both roles, so that device mode can be added later
without changing existing device trees.

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 .../bindings/usb/amlogic,t7-usb.yaml          | 78 +++++++++++++++++++
 1 file changed, 78 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/usb/amlogic,t7-usb.yaml

diff --git a/Documentation/devicetree/bindings/usb/amlogic,t7-usb.yaml b/Documentation/devicetree/bindings/usb/amlogic,t7-usb.yaml
new file mode 100644
index 000000000000..a84e1218d1c7
--- /dev/null
+++ b/Documentation/devicetree/bindings/usb/amlogic,t7-usb.yaml
@@ -0,0 +1,78 @@
+# SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/usb/amlogic,t7-usb.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Amlogic T7 USB controller
+
+maintainers:
+  - Neil Armstrong <neil.armstrong@linaro.org>
+
+description:
+  Dual-role USB controller. In the host role it is an xHCI.
+
+allOf:
+  - $ref: usb-drd.yaml#
+  - $ref: usb-xhci.yaml#
+
+properties:
+  compatible:
+    const: amlogic,t7-usb
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    maxItems: 1
+
+  interrupts:
+    maxItems: 1
+
+  power-domains:
+    maxItems: 1
+
+  resets:
+    items:
+      - description: USB block reset, shared by both controllers
+      - description: controller reset
+
+  phys:
+    minItems: 1
+    maxItems: 2
+
+  phy-names:
+    minItems: 1
+    items:
+      - const: usb2-phy
+      - const: usb3-phy
+
+required:
+  - compatible
+  - reg
+  - clocks
+  - interrupts
+  - power-domains
+  - resets
+  - phys
+  - phy-names
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/amlogic,t7-peripherals-clkc.h>
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    #include <dt-bindings/power/amlogic,t7-pwrc.h>
+
+    usb@fde00000 {
+        compatible = "amlogic,t7-usb";
+        reg = <0xfde00000 0x8000>;
+        clocks = <&clkc_periphs CLKID_SYS_USB>;
+        interrupts = <GIC_SPI 130 IRQ_TYPE_EDGE_RISING>;
+        power-domains = <&pwrc PWRC_T7_USB_COMB_ID>;
+        resets = <&reset 4>, <&reset 6>;
+        phys = <&usb2_phy0>;
+        phy-names = "usb2-phy";
+        dr_mode = "host";
+    };
-- 
2.56.1


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
