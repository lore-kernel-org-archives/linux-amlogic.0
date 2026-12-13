Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87253606AD19
	for <linux-amlogic@archiver.kernel.org>; Sun, 13 Dec 2026 10:04:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yntbdYe0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ZKaGenweodGvbDmCoN5FA6TlnNc99NbHRs6OCejz8m0=; b=yntbdYe06XLycXX6opQClhnkvS
	HO4Ad1gjKn9teA1wUSHanAFRfXaQ1bp2GFg8ivmz0f2XNbXjubX/3mJbBPIV2kCoHnYPNz1mBmJXe
	0ZsMRJv/j+Yw+QJKhEUo+j4Q5Rke5Ng5fYVZ8gUW0qI/CJfK5EkMMFQ7u0Rly0/Br6MEAWldHQhXt
	BIgAtxSoTyyuKrGTVUz3gcEWXvYmZ4DqxLo8ErT27eRIWG8KDnZ144EX2PXj47Q4LKhUoL+KQJEJJ
	0Y5jc8Zmqhn1ZgkvKLHBqle1Cf/RCLA2KdfJEu7LBmcK6qbecwKCd1USPspu7V1kmkjwq8bHmO4yR
	MPFtdMBA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcgRj-00000004Vfu-0E8O;
	Sun, 13 Dec 2026 10:04:47 +0000
Received: from mail-wm1-f42.google.com ([209.85.128.42])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcgRU-00000004VEO-1ujM
	for linux-amlogic@lists.infradead.org;
	Sun, 13 Dec 2026 10:04:34 +0000
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bc39f8eb98so3828645e9.3
        for <linux-amlogic@lists.infradead.org>; Sun, 13 Dec 2026 02:04:32 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797156271; x=1797761071;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bLGqYXZOFq9r/e24FNusQ8MBSOlAbQk0PI7XPMyRJqA=;
        b=nvDb3guVGwkVl1s1yNbD8QFonsVJuosznaLlnNM5ewSpx1FF1eBBFas7EZx7lpOkxf
         7FclrF7C1WN7RIn0XXIU1vlPmFKIxYW4QEuGTEbKrEzUfcAxzqtp18+xtvf77grLAJc8
         2WHxhZ4VnlGDfWZcQ/2Z4M52e1LlOSISzysQLyKqN32YsDD1jU1Abos/QLl3U6QQ7mnG
         hZpIjM3Inc7cHz9xS69N4IizR8UuomdsL4lYeFOO+eZ8I/nfHKCVAlrGzLeozRwFS7HT
         j8c9HmuG3qa7SP6M1sFJu6SkZRs6LjSCyD5FdeFx8N0wYSopjPIxP/ylEL+BDLOkuVSq
         CC5g==
X-Forwarded-Encrypted: i=1; AL+hErHiuvbwyaOldMx2WwgqQpnWX39oTDuqm3iCLKxwtDmyiZV0P6TWdfNCIjU9ZvSXZNLB0JuWmxUjjxHcTuu9@lists.infradead.org
X-Gm-Message-State: APuU4Z9O/qekEar8p3voN0qYKk+wMMromzq+E3+DxHgjFDafKdab8uwA
	YGLhQETh4EntqOiVnc6QlqYD10Ip9x1MgVhN+vz+tcitiWy9MnLypi3a
X-Gm-Gg: AZFdTZe7Z6Id+Dbi4o9E6IWaNAeppdDviXhHh2Q/sRoVTwELgh3vNQnUE48XSkrA0nY
	GqdFL+eqIOnDRT4q3pp5Mm1s0lRM0gemNz7wG3Ve1uqmQCIaPZ2pSoSsQKD+VE9+ZJCTfKwIgzg
	JdCAy4Anc4QIemHbYvoPJosJCJawjdsxOGWTkHpMCgetdLIopuu7Vk6USUoiuoZcnR3o3oIJ8wB
	p+Ksm+rCuz8xrn/zvqnq3Rsn90hHV5dUu4a0Bvb76o68/wjzlAUKgbB5Rdo7UmsSw92wk4NMwml
	RKt5Tz/nOMc31SbBqgmKQAN4+rR0AiLuMu5+AZwaU8QAj43+zMxUXOgLyJKKPf1VfOB8OdjLzWX
	wicF1AfhKlDSNLw6lU/DO1I1wePknzGgR+qFR/BKY3N5knrGMdsPAjkRufq4rKuUE3qK58vLCib
	bb/u9XivFRnZ9eElDQwfUC86TOaAu6rPrF62tyWquhT0bEv6vCIVfVUMX6MSXUcGnbr6IxTIm2m
	OCD8w/xkrZlnL/wT1/8E+sSa+HMCF1WUIewy3PZy3AZhKKdk38i4yeACvtbGlN/3iwgBnrtwmXT
	HN4m+7JdUTpk8HrWZUdEl2xDQ/97Q3OTEfdsr6sP2qVSrVErvRHctWglzY5vFgFNIPGJa+VAVAa
	ODUL9o863h0ZHJs1qyrFNI7TM
X-Received: by 2002:a05:600c:8b85:b0:4ba:493b:3401 with SMTP id 5b1f17b1804b1-4bc34d1a582mr61042955e9.9.1797156270714;
        Sun, 13 Dec 2026 02:04:30 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ba3e4sm195143905e9.15.2026.12.13.02.04.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:04:30 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Lee Jones <lee@kernel.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Vinod Koul <vkoul@kernel.org>,
	Ulf Hansson <ulfh@kernel.org>
Cc: Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Xianwei Zhao <xianwei.zhao@amlogic.com>,
	Jian Hu <jian.hu@amlogic.com>,
	Jianxin Pan <jianxin.pan@amlogic.com>,
	linux-amlogic@lists.infradead.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	mfd@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-phy@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org
Subject: [RFC PATCH 05/22] dt-bindings: phy: add the Amlogic T7 HDMI TX PHY
Date: Sun, 13 Dec 2026 10:04:04 +0000
Message-ID: <20261213100421.907799-6-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213100421.907799-1-tanure@linux.com>
References: <20261213100421.907799-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_020432_611830_B280468C 
X-CRM114-Status: GOOD (  12.58  )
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

The analog transmitter of the T7 HDMI output has no binding. Its
registers are in the analog control block, next to the HDMI PLL, which
has its own clock driver. Without a node of its own, the display driver
has to map that block and write registers that the clock driver also
owns.

Describe the PHY as a separate device.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 .../bindings/phy/amlogic,t7-hdmi-tx-phy.yaml  | 39 +++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/phy/amlogic,t7-hdmi-tx-phy.yaml

diff --git a/Documentation/devicetree/bindings/phy/amlogic,t7-hdmi-tx-phy.yaml b/Documentation/devicetree/bindings/phy/amlogic,t7-hdmi-tx-phy.yaml
new file mode 100644
index 000000000000..8fe27b1b31d9
--- /dev/null
+++ b/Documentation/devicetree/bindings/phy/amlogic,t7-hdmi-tx-phy.yaml
@@ -0,0 +1,39 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/phy/amlogic,t7-hdmi-tx-phy.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Amlogic T7 HDMI TX PHY
+
+maintainers:
+  - Lucas Tanure <tanure@linux.com>
+
+description:
+  The analog transmitter of the T7 HDMI output. Its registers are in the
+  analog control block, next to the HDMI PLL.
+
+properties:
+  compatible:
+    const: amlogic,t7-hdmi-tx-phy
+
+  reg:
+    maxItems: 1
+
+  "#phy-cells":
+    const: 0
+
+required:
+  - compatible
+  - reg
+  - "#phy-cells"
+
+additionalProperties: false
+
+examples:
+  - |
+    phy@fe008200 {
+        compatible = "amlogic,t7-hdmi-tx-phy";
+        reg = <0xfe008200 0x18>;
+        #phy-cells = <0>;
+    };
-- 
2.56.1


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
