Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD4DE61AC6B2
	for <linux-amlogic@archiver.kernel.org>; Mon, 21 Dec 2026 17:50:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kvQzAh3P
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=BiCYbAaQp/bk3wWNqyb1BedUSeKvzwpTtbDqITY3Jug=; b=kvQzAh3P+gvwNJ9rFrd2se3iYF
	giJKc+nGcbwVGiC14jjfizFoy0g03/8dzgsVO0Z3TOcPKAxnJxOfX/C3lO4k+n8GEzRhOD5mE6aaZ
	CIbVeOsiixTzkZMSOgR0PuZ78AtTDqTlshaAyFWCwKtmw8jik5WY9uOIag22GERyKv8WZeVYSgoop
	vfINbctXxbQzt7VAwj6KLYtLTiIOXJVH0w4Xk88lJheer4rIJ5gWuwfr2qAnWPq3Gzw0ggi3uUyhw
	3+DI2gFqpFxdBiprNyWMNx91pOtltMYijFgDte89zZFV2rGVYXlPvyKXOoBYb//6gKlsPPUAqB5C+
	TvUY9olA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfhWs-00000008qi0-17l7;
	Mon, 21 Dec 2026 17:50:34 +0000
Received: from mail-wm1-f46.google.com ([209.85.128.46])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfhWN-00000008qGt-2Tnm
	for linux-amlogic@lists.infradead.org;
	Mon, 21 Dec 2026 17:50:07 +0000
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bd8159a322so268085e9.1
        for <linux-amlogic@lists.infradead.org>; Mon, 21 Dec 2026 09:50:02 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797875402; x=1798480202;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kblomGqPN7IplR/lCG/Mc7o4El31S+MMHEFB3xO8Jjg=;
        b=Mrq22CpoT3IuADa5Mu03RABbwVrvc1FEMhLbJGu/P4EyhCY5tbnTpak/9IEpAH2kS8
         SI3Aq8RCI2nfbZonioUgZIxl2AjdHZaP1kIQKiXDvcpJT47V88yj1Jxm8w64/HDDWk70
         LmrQ7WsScYpPPOleXKsofh6ulSck2SDPTqJVUjE/WxP4rXrYXNWT/ZHB3J/rA4bngNsp
         dok2NZYHlZDSLXRW5R1/il8AhROv9496pmZYSjF+IpaQekApFGy+qcjSdToe03X5sC3t
         JZMhylKphBTsREbcfi5BHWYCg1jsEcLKqx0anoVfkuNsfZ9lG5pfsTUD+u2R9mCAmVK/
         RKKQ==
X-Forwarded-Encrypted: i=1; AL+hErFWbzgUlH6BvVzIGv0BbF+VmIKYCgYftA749WPqp9mdYsL1uqVziDwhAmoqHfU/scJfHL84anFaFze7E4fI@lists.infradead.org
X-Gm-Message-State: AB4q+uH+eQ2ieJo+lqchbK1up9DbWLYGys1bmz7dr/+xIWkW0bCLNeLx
	YgIfg8btkaCkHYuj1CYHtp9VK92RmYVu1WO6cQXaE3uHhBq3qvAXoNnj
X-Gm-Gg: AZFdTZdk4t4jn+H9+UppZDy6GOef3yAxrtgggJA3iwqS+Md0aQ9ew7PWEunEIEwa5N0
	/1opq6jIdEML5FnzWiQk1/pLqeb7yevO8q4hQlMS7uw0QTNH6WJ53gkRXW1zpDlaqkL6QYa8D07
	h2+oiwT5etLflLiW7rWHqUYIPaplr9f7hYSRcKIs3pc3lZiWIKhREBxgBW/Sm5G0MfBCxvtpBcH
	KyZRgyNVKl+OCLkGhI7bLTahMLEKZXbq97pdR3RZifE7Z6iRcEzxJ4BL09HxDu5CuQG7h4XWe1T
	6mX9dN7VCxAsYyYFbdLQnuz0pMkniSM2mlpi04lxy9udeSbpxE4vIRhcoueIAO0iyyyC0SSwJG/
	9ag1m+8M2T1ShQhjV5ujuM4oi65yc01JurhsG31uyWo28QsktU4zCnQsh/3JCIcnzb6nOXD019M
	grNQnngcP1SXEoWT7gfW9WbE0pFoldocCjU06sxS0gNzjWSfOTJ/PhHBZREZX0fzq8Q0jItYXgD
	yhAiQ5PJ5Mf0R3IKAqmKpdl3VwL+zLHQKqB0fLDsYhvcNqznh2T5q8Zobaqze6C/LTfEoGPeawn
	jJGmFijmqwoiBrSZ0zpSdAW+4Q8m88xBvsy5Lrkx1mcIUv3KPaO2dBfEj6n1kanGHlJmsBb5b65
	KGU5oACnYyQZDf/0kXNI+L2dF2/ZnxzK8FxzO0fce9BCajQ==
X-Received: by 2002:a05:600c:e54d:20b0:4bd:ca55:7194 with SMTP id 5b1f17b1804b1-4bdca557424mr26984695e9.33.1797875401509;
        Mon, 21 Dec 2026 09:50:01 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef9d2c7288sm13643536f8f.58.2026.12.21.09.50.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 09:50:01 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Boris Brezillon <boris.brezillon@collabora.com>,
	Steven Price <steven.price@arm.com>,
	=?UTF-8?q?Adri=C3=A1n=20Larumbe?= <adrian.larumbe@collabora.com>,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	Chuan Liu <chuan.liu@amlogic.com>,
	Conor Dooley <conor.dooley@microchip.com>
Subject: [PATCH v2 1/3] dt-bindings: gpu: mali-bifrost: add the Amlogic T7 compatible
Date: Mon, 21 Dec 2026 17:49:56 +0000
Message-ID: <20261221174958.478862-2-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221174958.478862-1-tanure@linux.com>
References: <20261221174958.478862-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_095003_659341_7D59F0C8 
X-CRM114-Status: UNSURE (   8.98  )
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
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The T7 has a Mali-G52 GPU, like the G12A, and needs the same Amlogic
power-up sequence in the driver, so it falls back to the G12A
compatible. A T7 compatible first in the list lets the driver handle
a T7 difference later without a device tree change.

Acked-by: Conor Dooley <conor.dooley@microchip.com>
Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 Documentation/devicetree/bindings/gpu/arm,mali-bifrost.yaml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/gpu/arm,mali-bifrost.yaml b/Documentation/devicetree/bindings/gpu/arm,mali-bifrost.yaml
index ece2b637cd41..dc26e2a9871f 100644
--- a/Documentation/devicetree/bindings/gpu/arm,mali-bifrost.yaml
+++ b/Documentation/devicetree/bindings/gpu/arm,mali-bifrost.yaml
@@ -36,6 +36,10 @@ properties:
               - rockchip,rk3576-mali
               - samsung,exynos850-mali
           - const: arm,mali-bifrost # Mali Bifrost GPU model/revision is fully discoverable
+      - items:
+          - const: amlogic,t7-mali
+          - const: amlogic,meson-g12a-mali
+          - const: arm,mali-bifrost # Mali Bifrost GPU model/revision is fully discoverable
       - items:
           - enum:
               - mediatek,mt8195-mali
-- 
2.56.1


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
