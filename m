Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4943A606A6AA
	for <linux-amlogic@archiver.kernel.org>; Sun, 13 Dec 2026 11:25:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1c6x7gnH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=5g4gKnkYNGZP6/S+7Yd+HjQMyB8X7XQv5bnMWQv8/VY=; b=1c6x7gnHbFfogd/uUC443eEjI1
	YudboHFHbJQerAgmByfU7PlLn/YQPaPKOQYh5qPTUVXskNcdpaWxh/n2N4Gs7dMex6A5OiFESv9zy
	+G7IjEwWgxHKSiWYICB31BUSCf7UC35Y+2EA0xyst8cT8j7KemAV05wYLoyYsgHTdrB0GB5rX9VQd
	7vp1NmWboskRzZ5REprz9clZIHIv+XVnDiUcJ7FUiiaZd7cl3lS1AV7aQVZckOxlekKdIZ3qpEkxz
	/IuspHu3bLCXQ3saPtF/FWX6SqnvKnk/QELPodw5MUGn834Kx329c73eMsx9AZrbYOuOu8w/zcIcZ
	Qmwm+Y5A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xchhe-00000004gYj-15CO;
	Sun, 13 Dec 2026 11:25:18 +0000
Received: from mail-wr1-f42.google.com ([209.85.221.42])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xchha-00000004gRh-0J8U
	for linux-amlogic@lists.infradead.org;
	Sun, 13 Dec 2026 11:25:16 +0000
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso1826812f8f.0
        for <linux-amlogic@lists.infradead.org>; Sun, 13 Dec 2026 03:25:13 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161112; x=1797765912;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nGIeRZpY7Ph8f2PfZhuxV+fR7VSIHUelo4zIKWG4gOQ=;
        b=gHt8owMzakPNbKGXcHW3Mh+SM8xMkfNMwf9oMs/++NRGUeG83nbxL49/oTmM1swfAH
         A8NdxvBbbKWAY6lZbv9Vf2Dw40TSmBj7QVdHWjp9HEbMpJzgSe8r9zWRiv0bqFROuTuf
         Y2okzue8aycamo8wAX+XRVUXQLh0RIaspPzMl6/YE4tG7Lxz8PiAxt6pPMlft/EC7xnn
         myGsVNtXY5w5szcqrGSL0p9oAfjEtn5xd/pnnJ1IvkIaa0V+ixgJnADpmSZk3UY5oIrz
         CcVWcWdVcInetDge0hKLZYwpjKuAU8HQCLOTb4vwCxJ3VjXsJZwuXUeuNHT9kEQUdRaw
         VHLw==
X-Forwarded-Encrypted: i=1; AL+hErF0FvRgU3trFHeQpRNLbt2hhpGJOddWtgbIDMqqWsHZVxeKngrXEYKt/9L8OYZsRCqJ7O8vp8hXQcghYnNL@lists.infradead.org
X-Gm-Message-State: AB4q+uEQ5XyeE+Np/EQ7arficwCDVX3Q+1HA8syuChEJLvER/QjwuWIp
	s9mIphI6yW1fPddBwJIEfkmHsfMYN5lYKKFyujNuZBFLo1SBszkluLwQNbzCckIX
X-Gm-Gg: AZFdTZd5jqjcn/kLuXv0Y+2vs6M3jNx5kRbX+17q3T0qLXNtKycze7GCOpsmIjiiPba
	755uKYVYF5U5is7kuqVhj7rrV2GksJCh07KnZKv+cOFnSkZ5xjfN6YZ66im/7HOcr+CaHrqPf86
	9N4m/xDGUfvBZ/MD5s5CzX7Py5Smo69TTGltSIOYzCWfwflk/q9BND3g9OxPGNvcVNvbeAOa1+W
	IsJWJcFv9FAoVx7OXBpBOBP69iU17wjgpzxD8mNt4LaqwkR92T1UKqaXP8PNdfs0Sya0R8XYV4d
	2I0qU45eZHXcZEPg7QZzLd4HNYoBBOT/CKvEhWYvCqJhEykCv6BK7i2CM+rll9XaG0BOvXIxpFZ
	Hhgyqf0Ue1ISLVI+QF0TDaewBi/t4v8yfZtC8qjvLxezZk412XxmTdqq8pJqujqjzGQN9OBeKWU
	4CEli+lrrfDsFSorb5TOd4gI3Qal+w7peOqDlVhvRAhxZ31QCoILeNAbDr0tAb3KUp3aY91Iphs
	Nd+Mw5wwqYbqYI/je3rYv/jPa8hsU78qqr7kMLiVC2wMsUjyeh+wVLEfF12jN6fpSALgo0vbj8T
	d9kUIwqyAgFLQoeMRNa6zSaZUIZeW4d6WldiCEx4pYSJeHWZ7liVY3f+OHcXq6YJGwpeChyy/fL
	Z5eSIMgbPzx+R44cOq4J4iFLs
X-Received: by 2002:a05:6000:2006:b0:48e:6419:ddf2 with SMTP id ffacd0b85a97d-4e5582402bcmr5342098f8f.17.1797161112129;
        Sun, 13 Dec 2026 03:25:12 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c2093d2sm3651464f8f.14.2026.12.13.03.25.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:25:11 -0800 (PST)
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
Subject: [PATCH v3 01/10] dt-bindings: phy: amlogic,g12a-usb2-phy: add the T7 compatible
Date: Sun, 13 Dec 2026 11:25:00 +0000
Message-ID: <20261213112510.961141-2-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213112510.961141-1-tanure@linux.com>
References: <20261213112510.961141-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_032514_154271_F00F9EBF 
X-CRM114-Status: UNSURE (   9.88  )
X-CRM114-Notice: Please train this message.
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

The Amlogic T7 carries the G12A USB 2 PHY with different tuning values,
so it needs its own compatible.

On the T7 each port also has a small block of control registers that
take the port out of reset and select host mode. They are per port and
sit outside the PHY register range, so the T7 PHY takes them as a second
register range.

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 .../bindings/phy/amlogic,g12a-usb2-phy.yaml   | 53 ++++++++++++++-----
 1 file changed, 40 insertions(+), 13 deletions(-)

diff --git a/Documentation/devicetree/bindings/phy/amlogic,g12a-usb2-phy.yaml b/Documentation/devicetree/bindings/phy/amlogic,g12a-usb2-phy.yaml
index 54058d2e6053..d80821ab8eab 100644
--- a/Documentation/devicetree/bindings/phy/amlogic,g12a-usb2-phy.yaml
+++ b/Documentation/devicetree/bindings/phy/amlogic,g12a-usb2-phy.yaml
@@ -16,9 +16,13 @@ properties:
       - amlogic,g12a-usb2-phy
       - amlogic,a1-usb2-phy
       - amlogic,s4-usb2-phy
+      - amlogic,t7-usb2-phy
 
   reg:
-    maxItems: 1
+    minItems: 1
+    items:
+      - description: PHY registers
+      - description: port control registers
 
   clocks:
     maxItems: 1
@@ -54,18 +58,31 @@ required:
   - reset-names
   - "#phy-cells"
 
-if:
-  properties:
-    compatible:
-      enum:
-        - amlogic,meson-a1-usb-ctrl
-
-then:
-  properties:
-    power-domains:
-      maxItems: 1
-  required:
-    - power-domains
+allOf:
+  - if:
+      properties:
+        compatible:
+          enum:
+            - amlogic,meson-a1-usb-ctrl
+    then:
+      properties:
+        power-domains:
+          maxItems: 1
+      required:
+        - power-domains
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: amlogic,t7-usb2-phy
+    then:
+      properties:
+        reg:
+          minItems: 2
+    else:
+      properties:
+        reg:
+          maxItems: 1
 
 additionalProperties: false
 
@@ -80,3 +97,13 @@ examples:
           reset-names = "phy";
           #phy-cells = <0>;
     };
+  - |
+    phy@3c000 {
+          compatible = "amlogic,t7-usb2-phy";
+          reg = <0x3c000 0x2000>, <0x3a000 0x20>;
+          clocks = <&xtal>;
+          clock-names = "xtal";
+          resets = <&phy_reset>;
+          reset-names = "phy";
+          #phy-cells = <0>;
+    };
-- 
2.56.1


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
