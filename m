Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1A01606A31D
	for <linux-amlogic@archiver.kernel.org>; Tue, 15 Dec 2026 23:01:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=S9mLSxn9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=3J2Ea9tYHrjY7ivIcVBSCXRytEgSKXXyAzbPF+Z5Kq8=; b=S9mLSxn9TKav15OfBtTbO3t6ux
	oNJg4ehWrNd/04mLImoZDQqvXtDZLf9jKpxPx4df45kjIrvyOYdEZpONBjeUCqlYQXg7R8Db2NhBh
	iy0mcvwk9+s+eHJu/ew2kE602r/AGDFG14h63r7bSgUx2LsjXwrzQ6y3z1Si9mxNLJ5ahsvgqb88R
	DwPFAdg8txhx/Hxw43WCUvD3gqNkFJmKy+SR0xNLAcMeSySyu/eAxXWakUvWB2nQv3An+tAPGuuU/
	yXVwXeURGRUyK8+tSWpTO1u5A5dX0EenDRhgrRXMfdGPVS+RfCmlbUtjj68cnXGAiWwGKXTat/5kh
	EpBcVRkQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdbW4-0000000BnNe-2Uyb;
	Tue, 15 Dec 2026 23:01:04 +0000
Received: from mail-wm1-f54.google.com ([209.85.128.54])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdbVo-0000000Bn0Z-17tP
	for linux-amlogic@lists.infradead.org;
	Tue, 15 Dec 2026 23:00:50 +0000
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bc287e4799so12602895e9.3
        for <linux-amlogic@lists.infradead.org>; Tue, 15 Dec 2026 15:00:47 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797375646; x=1797980446;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=M7lyGFl8L2I5Nlzw0vBZoi0BKSD/7fxqP1R48aifxwU=;
        b=PHb+PzNbSBEGvppWn+/KJr3wjCt/YW8NlUWhrZn3YfGWf4eLOBtDxItk1hQ5sRcmG8
         nAeeAWc760MuTXQVa31dmfZxEtAHSEh+DkMgWKUETjnrfS+VXWSrI1hd4FlEIeplt8p5
         wV2z5g8oIpUtyV6vidHhP/cKXa7ua3fL+/vqSd+kYkHZVLdWU3Fc7mlwb/M4yUehZ7r0
         HeyCf93Zmdi/4t9+sMVK0D819gjAEdiAfXgbOVseDb1K9kttGfHnXUnHmGoQ5ITQt4t2
         8C1nfUsUOipLSPxTPen141WL+NGrprpPlOy1wZexkkx7az1im+4wWjN8FSVkau9uLYMK
         HrXw==
X-Forwarded-Encrypted: i=1; AL+hErGfB1cXf0JXDYNyvJsiYGug2HUl4X38hewKpWpED33Roub6lWb/WytzKUXUjftunA26aM/9sM/ogmO4gEg/@lists.infradead.org
X-Gm-Message-State: AB4q+uFFlVtpmoRx21CNOaZ+kgveKBj3XoD/J9qPkSzixCksoymceeDw
	n0LSOlIYeGwHa92LxIjTX6aPVoBiKiuqRGQgqf9HIOcqOXV4vb0mIWbQ
X-Gm-Gg: AZFdTZcizwZKYodwOlPehEtpzHxAdGhXCjJj5Cj2Ltxpn6Sk8EQdN5aYMQEhLsAdqBG
	fhDcDLIy5zcNWoFw/+Aks5ntudLXuylryxRmNFW9pL/eBfxBeLXCJO9L65ZAJFIyKtDaG43WkgS
	Dc09GxQFq3R77UsUoxljCRPVJ+hrk1WDAZCmPadOokuNour/5yV7yfsxwVfYTFvgm/92bGYNC8Z
	YN7cJtUnh+H9zBLR7fyenQXMYtta2XTinSnWakS02wqxMAbvaRnprXgQjTAzcsOPQZ/ap3RAgQ5
	AOM2QPwLu+CYH9/ZBAPUSfhcadlkmjlxJ+f+O0VnDQfeirrcMNleJCwzCIoJ7tUoKFiy/yXKQoc
	L7sIVUqNkYHE0eI/D87cc7kvgr/QUzzNdngU6SbTpMZXyrAC28tyy8PzwTKzgJp3x/HfFssC6f0
	tOIztP8xWU7fgH53l9n0YoLCI37ZXk1IwXdIeWm/hseW5dYzPXFZ8MMrDrg5hmuxhiEUWwcwUc4
	jbtK+n71ZpyzzJQZTG9NKHYZFx3nRuDDClsSKdU4oi7H6W3WMLKTVGX49mgRNu4c+fps1tcfttX
	ffAd088F+zfQ/JbVUKwL2V9SeFWEkc/mk6QrCb72vsog47Hhi0Pm5IrhvRYGuD8IU/+b5E4vue1
	w1GXn6gNG5EN6kSaLyZ+KXMnHfQ==
X-Received: by 2002:a05:600c:3496:b0:4bd:8c0a:316c with SMTP id 5b1f17b1804b1-4bd936aa38cmr7370055e9.7.1797375646306;
        Tue, 15 Dec 2026 15:00:46 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd9348ec04sm8638465e9.4.2026.12.15.15.00.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:00:45 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Yue Wang <yue.wang@Amlogic.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Jian Hu <jian.hu@amlogic.com>,
	Igor Velkov <iav@iav.lv>,
	linux-pci@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-phy@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-clk@vger.kernel.org
Subject: [PATCH 4/7] dt-bindings: PCI: amlogic,axg-pcie: add T7
Date: Tue, 15 Dec 2026 23:00:34 +0000
Message-ID: <20261215230037.460215-5-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215230037.460215-1-tanure@linux.com>
References: <20261215230037.460215-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_150048_966855_94863202 
X-CRM114-Status: UNSURE (   7.67  )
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
X-Spam-Status: No, score=-18.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On T7 the memory controller blocks DMA from the PCIe controller,
except into one region that the secure firmware opens for it. All
device DMA must be bounced through that region, so a T7 node needs a
restricted DMA pool in memory-region.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 .../bindings/pci/amlogic,axg-pcie.yaml        | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/Documentation/devicetree/bindings/pci/amlogic,axg-pcie.yaml b/Documentation/devicetree/bindings/pci/amlogic,axg-pcie.yaml
index d67cb7a850a3..7565371cb83d 100644
--- a/Documentation/devicetree/bindings/pci/amlogic,axg-pcie.yaml
+++ b/Documentation/devicetree/bindings/pci/amlogic,axg-pcie.yaml
@@ -15,6 +15,17 @@ description:
 allOf:
   - $ref: /schemas/pci/pci-host-bridge.yaml#
   - $ref: /schemas/pci/snps,dw-pcie-common.yaml#
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: amlogic,t7-pcie
+    then:
+      required:
+        - memory-region
+    else:
+      properties:
+        memory-region: false
 
 # We need a select here so we don't match all nodes with 'snps,dw-pcie'
 select:
@@ -24,6 +35,7 @@ select:
         enum:
           - amlogic,axg-pcie
           - amlogic,g12a-pcie
+          - amlogic,t7-pcie
   required:
     - compatible
 
@@ -33,6 +45,7 @@ properties:
       - enum:
           - amlogic,axg-pcie
           - amlogic,g12a-pcie
+          - amlogic,t7-pcie
       - const: snps,dw-pcie
 
   reg:
@@ -84,6 +97,12 @@ properties:
   power-domains:
     maxItems: 1
 
+  memory-region:
+    maxItems: 1
+    description:
+      restricted-dma-pool region that all device DMA is bounced through. The
+      memory controller blocks PCIe DMA everywhere else.
+
 required:
   - compatible
   - reg
-- 
2.56.1


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
