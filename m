Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03301606A68C
	for <linux-amlogic@archiver.kernel.org>; Sun, 13 Dec 2026 11:25:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SrS9qGQ8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=rYCJRxtXQ5hl2GUlGIAsTCxNFanN/TTZWCN1kCMTItc=; b=SrS9qGQ8VAVLmFa5eLWxYHq+0f
	saI8KYAkTz3PX0Zy9Yn6pQLg85TnLvea3tdYBgp7N//u9o8Ut7lJm4TmZfj81l2G/t37RjDg9brJ1
	fv7HEj3P4Ap6x+4+W1G8wjj6ZuualsdL7LJ5CjJNqR2BaZfFnr8hMmX+dUXKQPChRBJ79oxnY53Ab
	QBw1jthJH/QKt2pGRM0OAeGNGvdMa9PSl9ZkdpcEje29xOBI80q2iTO7qVTc0dEBP40hngvOkTKOZ
	Ntd9AG86A5eBro4iqmbzide//pDAGOCJrKJ5ALYUs+5mfIFdJU0uVwOeH9jEYH9roGgQjE36EBhEY
	5DoLu0vQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xchhl-00000004gkW-0O8Y;
	Sun, 13 Dec 2026 11:25:25 +0000
Received: from mail-wm1-f51.google.com ([209.85.128.51])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xchhb-00000004gT5-3WiS
	for linux-amlogic@lists.infradead.org;
	Sun, 13 Dec 2026 11:25:17 +0000
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4a35a60499eso19099645e9.0
        for <linux-amlogic@lists.infradead.org>; Sun, 13 Dec 2026 03:25:15 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161114; x=1797765914;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZZnnnLHHD02LznzKIvdUVs1ZvZL/F720OBXjWysMqRA=;
        b=ywG/sJ+yeb8IcaDHwoGwoWsaoRw5E/rfGZF9hICgnnd5UT93X9LXaggSLDDx+zmikW
         pr7oTw+7uK2Hy+85S4awgC6nCbFZs9e/cMtwaOQX+3OwxetVR8KALUwGm7ulegMZl1Z3
         DSbystwhBjFPMF5DeQzGvrcIOvm/QPYaUP1mFY/s+06DRVXznrd7P07TxJT+9OQdlj3s
         v6Uu1jkMCDDEkCjNjp7ivXxdgHQqdhuUstCKa3zaeQTPzDbF5DzQUKWWA58CobetueZC
         b7s3QitwrANK5oOeUa2Tr0D1FMmC/2CkwywCGcleMufj3MvCnV3t8Azk8itrGtAbcTry
         kRZQ==
X-Forwarded-Encrypted: i=1; AL+hErFxkN6D5u07WqHMfrBGRGdAblLsHYXidUQteZBfLoQ18szOOxaEcxuTV5CjRP8oXYcel7OO2UfZKxTmgLHm@lists.infradead.org
X-Gm-Message-State: APuU4Z9kW6RJxHrH+XNSS1zKx+NmS4b+pdhdbt9Tm/Qs0hbV0Uc6obi1
	2h+Fq7wIZpV4eJ7RMBOChHha5sdOaKIPUt8gxlXFubNXNsg0RCv2qxgI
X-Gm-Gg: AZFdTZeZFFCnHm4dFg8YUgLn3aVYB5thq1p7cSCDvEfebRKGn0Wtx7AP4vG4txCveQ+
	qxin6SkSUHeiNDDNmopG3OjycqSBigdeQgWqWFxj9NpPnZ43YWRw/nzBZHmW/WVC5PeEHWMUIRL
	QcjuvVWkxRnZaI6jC0VhrS+VtpCer+wRSMoVYgBmJoKU/gcmA1/IhLb0/hSlxQ0HsuX3VwtmDxU
	oQCJiv1RZdg5hEFPssFPXqUFMf8uQz7HcDYi4/T+YZrIwo26M28qBVEQR9FY/1Ja45dW4oe3aU9
	QURxgFb+rupjgZOZWX3kFkZ1EYDDGNoMCoICifrAj39M+Zs2H/lw+8VO3CF3yql2HSEADA/njUI
	M124sAa2gjcDQ3Mlct/UdU1tvtnig1DGwry0WE8+erlA/bZZHAdxi3pxfCG6L/2U0yzqY80qYjZ
	pYflrwpjqRQFxfciSEwJyyXrlNvFpbWZofNBZBzMq53SI+IdARV9DRIArC0BuGcBDn+xjHf7ymJ
	zuQIftTTd6QhhfoiRYI/n4TOmzjhjRsTzILVlWqnIHPX+vAajrzoOEfnj4i41PMmvV5PwrMZh/u
	XOJaziSsnkXAZcSm5P6XDgKy2YnlQSnPetWIZOoZ7P9Bfmq0LKuIFLiqQ1BzyNW3HLAbjMSGxc8
	OHDbEzxWXvG5wo7jCpDIwpusTvQ==
X-Received: by 2002:a05:600c:b90:b0:4bc:23ab:9b84 with SMTP id 5b1f17b1804b1-4bc368a5b6emr54526445e9.16.1797161113804;
        Sun, 13 Dec 2026 03:25:13 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c2093d2sm3651464f8f.14.2026.12.13.03.25.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:25:13 -0800 (PST)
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
Subject: [PATCH v3 03/10] dt-bindings: usb: add the Amlogic T7 USB controller
Date: Sun, 13 Dec 2026 11:25:02 +0000
Message-ID: <20261213112510.961141-4-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213112510.961141-1-tanure@linux.com>
References: <20261213112510.961141-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_032515_988572_CF1818BD 
X-CRM114-Status: GOOD (  11.79  )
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
index 000000000000..7fa0e5e784f0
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
+        interrupts = <GIC_SPI 130 IRQ_TYPE_LEVEL_HIGH>;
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
