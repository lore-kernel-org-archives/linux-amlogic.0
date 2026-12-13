Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D156606A68C
	for <linux-amlogic@archiver.kernel.org>; Sun, 13 Dec 2026 10:06:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3UTdc0fN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=oDeCmYH6mbQP0E2NxFelSZEyoRTGRXhl8dpOTQyeSIk=; b=3UTdc0fNyK/vgzuoGyu52rfB8+
	XbJn7D3Dl34i+HC1N9SaF4yvER45pzb7LZkZYNRgJC64k6ZuEeb+kVfa4OwiQxuEtCg6hVRb1dn01
	zaAHg02bqmlUNjnJyjJzUifNprbxmVUOnLJ1TkCZQ1jaqfQigOVq8qycMfKcz2cMI90oUWCd5Bjjl
	oN9Vw3CFSgy90E6OfM7Vkpoi5y5OUwixr6N2X6eb3ZL4Pu6QFIwVoUYh18wNXsde/MJ7/l1A5OjWG
	2zEKgEUwRRETL6UzcqVgXz//kjnf/zyX3v9QuyjS6NjPR8LpdpibbcVD/T4gDbSyqWo1IZvipiKnV
	aZ7kuRJA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcgT9-00000004XrP-2EPX;
	Sun, 13 Dec 2026 10:06:15 +0000
Received: from mail-wm1-f52.google.com ([209.85.128.52])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcgRm-00000004VmT-3XOX
	for linux-amlogic@lists.infradead.org;
	Sun, 13 Dec 2026 10:04:57 +0000
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bd813865a0so783645e9.2
        for <linux-amlogic@lists.infradead.org>; Sun, 13 Dec 2026 02:04:50 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797156289; x=1797761089;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=n27E12vnKtOepGhvFZOLf9QmjE0TPp2ddT/hxgjdDsI=;
        b=y0uBmoI6W3nV4x1/iu13utJVBptIg0qgFemcqiEUKgJNzp+pmkWvO8A5ylxMVGfMxS
         BQH7e077IyeX2PTW3AzdoSQvvDHMA4aoTWl5rwc6lpEaF6+Q0uHFC0UVRHIYB6SLeWZB
         PCUo6pItN/kZ6WT+yGjgesitssLD92W5iSoo0iO624ACK916CyBCC/AMxrAZ3um6H9Xh
         A2o3B5gjqQhoSyBMf0vNFRikMYdAmDUojDrHxBzZ6OBaNUw9I8+PTwcxh7z2VN05XG08
         OxKNCL82fZrsiuZHzZ90d2xgpqv0Voms+uZ5qJ3zLS0oIPgRkjhetfRnOlxVxR2VUsFf
         W+aA==
X-Forwarded-Encrypted: i=1; AL+hErEZBUCAaQzNfhgdJ+ZJ6/YDyaL2Z13vrpC9VZmPD7kVpNkxvpoKaVYqpHWN+YncpTreohnqxwxElne7qym8@lists.infradead.org
X-Gm-Message-State: APuU4Z8PVmIirvMigxN5tBNrQPDABGl1KH7m58TBzQvXxJDBuQkBgMLp
	xT+6UW49FTD+/QXB5QDQsClgZzWwiR//qnmoId6zJ8+t2zq0Uj4tmTSO
X-Gm-Gg: AZFdTZcl4fbYbY7ssvEcZYhJLSkHO+1CnHaJ+xMIszI8JKKlq689nlp1xMYAi29quNs
	XReWzcuhYv+C1L77/ANOib2yDVIuH7alaT8WRJlvneUd+9bzMPJVJySu+BuCI8yyecPKpPRdWSf
	2SlLMiCy/ouZWxKw/xXHgWlAgZVDYM8kOWfkcsuoKe9D7ui21tt067Y1jIEgrPf8QY9a89Tqr88
	VfY+kYta8a3GrzDrMScYycOBhHy/d/ErS47zLhCQwbCNw13Nc6aaUkA7Hi5sv9yQTG2hfNjpHpB
	ZZlISu+p5nHU8Lxcpid3uT5xJfC3p/wfNrH+XXXLWXpDp04SipP3MOVElIQtP1iuaq4os0QHvbb
	N8/dVjyoX+PnVLpyMUToDdtVWxrdN4EjCvmZITdOY9i4HVxrYfINs5DAB9FiMT8m6l4m6GBktPU
	9unXxcAnSUuJi1Fah8dS+BxZr88y3ElUZAHt4hob7Q/xNoz6xYJCga1sgdjPbzuZy5aSurHfxDC
	yZ3By0qXnB6YzatPBX8MxYQvXNfMEeMh6TibT54MaUu7Fhoso6bTfZN8tx2ph+lpPc+ZqanrTDP
	TInTCKnIci/4xDRsD9fOKmsbjWMh5n7v8xhWC3vyhF95y4B0lpkM64TCQyqbWLG3qS5+h2sFthp
	1aLEGA046SCn743NF8DY4VaAUxg6GF/hO055ql0qYelMn0w==
X-Received: by 2002:a05:600c:470d:b0:4bc:2b82:cf2c with SMTP id 5b1f17b1804b1-4bc368c8ddcmr55293805e9.28.1797156289052;
        Sun, 13 Dec 2026 02:04:49 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ba3e4sm195143905e9.15.2026.12.13.02.04.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:04:48 -0800 (PST)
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
Subject: [RFC PATCH 22/22] arm64: dts: amlogic: t7: khadas-vim4: enable the GPU
Date: Sun, 13 Dec 2026 10:04:21 +0000
Message-ID: <20261213100421.907799-23-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213100421.907799-1-tanure@linux.com>
References: <20261213100421.907799-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_020450_955370_677954CB 
X-CRM114-Status: UNSURE (   7.73  )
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

Enable the Mali GPU and give it its supply.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 .../arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts b/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
index 7409f3b51d89..f69a3158c4d6 100644
--- a/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
+++ b/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
@@ -299,6 +299,11 @@ map {
 	};
 };
 
+&mali {
+	mali-supply = <&vdd_gpu>;
+	status = "okay";
+};
+
 &gpu_thermal {
 	trips {
 		gpu_active: gpu-active {
-- 
2.56.1


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
