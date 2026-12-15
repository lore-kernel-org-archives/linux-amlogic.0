Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41D6C606A329
	for <linux-amlogic@archiver.kernel.org>; Tue, 15 Dec 2026 23:00:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vupCCukx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=B0SQhldZc1knA4xqH5dRhxtPd/yBokGcetOpSp/Hvlg=; b=vupCCukxJOSObdzXEiQYtHA0vv
	osy2qrxDJ41Sa//FqTPqxcX+cDfDbpozAD3x1iaY9EDPzQkRJvCs933LQIPPPuoYx0XwppvrupS8a
	KOGnJXttbE1dlQmKKF5OU7VjD+GlPhJXYnGdt4nEgFZ3eaZLFNel4MpwKYxyJbwKRiDvNLP51XLfb
	GCsHOWWjngdo1GmvpvzTLr65C8EBe4zdjDQp2bgJCPtO1uvU38DTk4Jb9QhC9WPYUJGvjNvMCcwDN
	4awCJgrO8NJSllb749UcSELeohMOn6MrRPiqOWzQ5UH9EGaQoeT7OZ6eagebdvuxbfrN54dvPGxwF
	Rqe621LQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdbVt-0000000Bn9b-3jjC;
	Tue, 15 Dec 2026 23:00:53 +0000
Received: from mail-wm1-f45.google.com ([209.85.128.45])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdbVm-0000000BmyL-0gKO
	for linux-amlogic@lists.infradead.org;
	Tue, 15 Dec 2026 23:00:47 +0000
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bc287e4799so12602635e9.3
        for <linux-amlogic@lists.infradead.org>; Tue, 15 Dec 2026 15:00:45 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797375644; x=1797980444;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4Q9EH1yqI1RD/QeiQhYJT5x1MxBpUE0lb5m3aOiGK9o=;
        b=EgMRC6wGr14vbqiNdtjAOvHNK1IgNkj2ysiFcDtOjKGSttZNVgyn3e9xUy6bMBeyir
         4OC/GFnn4o66h/wko8GmsOPK6wT/3FKhNj/ZZ+7s1ZGdq4LpRueikW+cdaYveB7k3Nuo
         QUitemRKLP6qXknqsY8w9QCatnFi3IAf490bHKowHbI1Aq4OWWU3sj6s1BTBISqrjFtd
         Zjlov08yKDBYY5cGeLK35tPnrP2T1RMShELuz1/JHUSxsCtUWE8yqEgE5UujVNjzxdz5
         /+HYWe7fRTN2hbaTbfXvQBXT3B1DVslYIV+VCKQ+GBjHcLMwmVw5ad5SofY9q5bKXrca
         LD5Q==
X-Forwarded-Encrypted: i=1; AL+hErFikpiwHZ34mkht+0ce1TUXOQl5zfUiv6ZHKeKkrZ+NhtcLZsTcYojshR6hXyp2fbdwEVtnvE2Of+m0m9J6@lists.infradead.org
X-Gm-Message-State: AB4q+uHHjIIVTw5aBwt1/75T1t9r8XSk70CHgZ548coDuflar6SJL7XK
	1F4y4euUaxsPbABksJcIOpOdtHh+fUIhu34DcOD4FtntiikO3nl+Tsu/
X-Gm-Gg: AZFdTZc9HiOIo8mh7ocgXq/0iQCkaJZIBnpfobWBlLEybbz0TfW8e+zrLCuo+RxKuVQ
	39LoG8Mk2riJS1FnlR0JdiDuGsXRwz/O0Bx46O3QTkUnFBDAle34IjTYTRpQFBrjnVQ6ch5rgkB
	QxP6lRVyi8Bhg1JXvgJoiCPfMYItAiD34EBPVhJCpzAwtcQX5oKXE8GksjqcuATy3wf8FQh8v/J
	CxiQpTzsx3mfXBBhSGSEFkqXMCgjYIUJOqwb5pJkllQrKWX9PZNa5hJM2C7cB/Li5rgamJzbES6
	TR1o41d1gPPjEKVYHzgib5i7GqfJ1iLoePrtJT1Dr8J17jfdWiJa9p/FGgfRcS1jOtJ9FaGMaYQ
	Jh0jLr7g+kac6mJKWD5WX/xYHZ4588tdcvt59TsIjhNsSkH9jfJom7zYbBIj0GCAMYOO66j11Oo
	WlIl8Qx3eVHDDacQxXBP1vSU1FZWtU6lbQKUaq735sia69HZcQ2KItsPTPYo7Lkbxeu6JmUu4OD
	Dfu7N/RGIE7JCsVBzc3DVnXDTGsbv/y7xBj3iNfPTd/tQgnEqVdKUM3FdBK7rW1REwr3j5nxf41
	281sCnBE8NWKSGjpzUidaldw+k6ro56BrC1H/0wdB8ox1rDDQ4hUV63INz37XAojwJ1FrTGOBWH
	QYW6WUbvW4fdkie2ExMhb4fgeBRW9uzAVq/azKvXR2lXnMA==
X-Received: by 2002:a05:600d:3:b0:4bb:7581:2bb9 with SMTP id 5b1f17b1804b1-4bd936b9fcbmr6082225e9.22.1797375644322;
        Tue, 15 Dec 2026 15:00:44 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd9348ec04sm8638465e9.4.2026.12.15.15.00.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:00:43 -0800 (PST)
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
Subject: [PATCH 2/7] dt-bindings: phy: amlogic,meson-axg-pcie: add T7
Date: Tue, 15 Dec 2026 23:00:32 +0000
Message-ID: <20261215230037.460215-3-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215230037.460215-1-tanure@linux.com>
References: <20261215230037.460215-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_150046_212215_C713B261 
X-CRM114-Status: UNSURE (   8.58  )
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

The T7 PCIe PHY has the same registers as the AXG one, but T7 has no
separate analog PHY in front of it, so it has nothing to put in phys.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 .../bindings/phy/amlogic,meson-axg-pcie.yaml  | 21 ++++++++++++++++---
 1 file changed, 18 insertions(+), 3 deletions(-)

diff --git a/Documentation/devicetree/bindings/phy/amlogic,meson-axg-pcie.yaml b/Documentation/devicetree/bindings/phy/amlogic,meson-axg-pcie.yaml
index 40fbf8ac3271..5a06b8fa8c15 100644
--- a/Documentation/devicetree/bindings/phy/amlogic,meson-axg-pcie.yaml
+++ b/Documentation/devicetree/bindings/phy/amlogic,meson-axg-pcie.yaml
@@ -11,7 +11,9 @@ maintainers:
 
 properties:
   compatible:
-    const: amlogic,axg-pcie-phy
+    enum:
+      - amlogic,axg-pcie-phy
+      - amlogic,t7-pcie-phy
 
   reg:
     maxItems: 1
@@ -31,11 +33,24 @@ properties:
 required:
   - compatible
   - reg
-  - phys
-  - phy-names
   - resets
   - "#phy-cells"
 
+allOf:
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: amlogic,axg-pcie-phy
+    then:
+      required:
+        - phys
+        - phy-names
+    else:
+      properties:
+        phys: false
+        phy-names: false
+
 additionalProperties: false
 
 examples:
-- 
2.56.1


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
