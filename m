Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CFB1606A322
	for <linux-amlogic@archiver.kernel.org>; Tue, 15 Dec 2026 10:36:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HvD0sUc8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=HE98+9Px1ZIBl7ikKmTVfKWYi8m7E+RH6tmIGXcvDP8=; b=HvD0sUc8snYYvqbhZF2E1R03Yl
	fR88yjGOM3KI67YE09N7wp61Sg3Bhf3rCXm0IBDfDD8mXUTIZ2zNHHOOEOtl9ICZ9Un5rJJuCfFlr
	YdNfsX7JdhM3VpBK0bSCgtkIjd41sjvXRzsOBLfVb7JvfhDknPu5J5fA0djiA/OZvzUsYJ2EOrVhI
	DRY5HT3H8RK3MKxhVWRn5Mf/6wbLa7JsDpAruqQaGletgLvK724OSdi3zjy6EkhWHEERbEFyQc39a
	lewmgE9bJO9mtWJ/RhpltCl/kLTPSgp381x0KDl5y0zUlnGaTBnJjUTuUUOUVV6gy+mRbXq6rpydB
	nIhe2z9g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdPtM-0000000AAyl-3CZs;
	Tue, 15 Dec 2026 10:36:20 +0000
Received: from mail-wm1-f52.google.com ([209.85.128.52])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdPtJ-0000000AAvx-2yOl
	for linux-amlogic@lists.infradead.org;
	Tue, 15 Dec 2026 10:36:19 +0000
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bd8494ac86so5693645e9.1
        for <linux-amlogic@lists.infradead.org>; Tue, 15 Dec 2026 02:36:17 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797330976; x=1797935776;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CZQUhN9TkjkUit1aIVub8JdXJn7w1FAWqYuRj9r/ZU8=;
        b=gZrJH7Nx3RxhIOr3Y2lBkyWMX+0vEw73rMHTfEqHCxrgpZZcuSb3S9x5NpkozxQmQl
         SFLO5Q0PtAMS1pwLRfWaTAX5WIA1BlHVN+oBXSZD5kHc++y4XTRfIX1aMJtnHPbhrRmA
         gesR7bOgDn9URdlk8M8wn35f4fhclU13s2tP9eVFEZSzesR0FVduljYzQoan2SjOLJTJ
         QjwDiAQZdymCBLQLKsD+sPuM9+0ODHCVaXrnG7gh8su+bKpOxyvlVkQvzKgK/sOL+6pd
         On/DlfZLc5oIqtRxOwH+1MZQNE7YRyzUfT1jFk/hzPD7N3+sH5BQ9EihgaqqrkxVZqF+
         9ZWQ==
X-Forwarded-Encrypted: i=1; AL+hErH/ydbWjjI48YumxWSK7oTnG5ZIHbbHvq8br1Z1rWSXFkd3RjjceqV3cLWIfkCwdJV20y8czCRaH4MyST9r@lists.infradead.org
X-Gm-Message-State: APuU4Z+IAOX1qh8fuvyqIKjKlTz31CpXZFpi51zJAs7qIXblP2zxoRr4
	56G0xi0noPmamFsvJFeORZpezVYzm8nADn5cYLKZGFHvw76jvsEUutel
X-Gm-Gg: AZFdTZfmUKU7pIOIKoTFyerlWkZdydV92L1nKRBwsORwfhSBI45EiL09bJRUpVxGD/O
	otjNkOd/nqUkl8daAK63pWpR7lLdf5PFpNRANmbzbMMibZE0nxpLDIkUBjrj6AenK10nAkAARdB
	BQfQztKZFVLs/lvBpSipbOom4eY6B/eR89AJ14/ri76WpJQOS/gNL7DofAqEztWX86uwbjB3+3k
	7gxkcqQozslCmKi7zTgSkzG6YSMy2Hy7ba5t1bb0TgiTkGg7vM+05CYnGx199qJvDd7XfUCBBsW
	Q7ulZbEgT7sQJyXIXneIKodTKQS8sGmHBl3ja1dcCOj7UJu1Ce6zZmZvBSr3ayV8yAVEJVs00mu
	sxff/7j9D2+CgaMbqPz7kB2xKItVTYThJg2STiTmqqrD642K663ByPJSISuUVncejY9X3YimsRv
	pyeSSkCmNL0QbD8xkX4wAtC95s1MN48u/ZI2yP/KNlImJbnda3M745JhnkzAM+wTScQmtY4yUv2
	vvsnvfbKSqHZjFIZNzWB77nr5+UMHEq510D6W/qDPltfLtucTJhUQCib/foi16L1MKLO2Z24NEp
	V2SQd/RZPbp7DCnfHdoQ4a4aYisuAqNnR38Qvm1br/JRmhmNAwvZ/cZEYh+9+4ssvb7+kfevTmt
	Hh07dMyqrUwyT78TZF6R2KaXO
X-Received: by 2002:a05:600c:8b34:b0:4bd:7f88:421f with SMTP id 5b1f17b1804b1-4bd8b933cebmr36516855e9.1.1797330975555;
        Tue, 15 Dec 2026 02:36:15 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e977cf782asm2611452f8f.6.2026.12.15.02.36.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:36:15 -0800 (PST)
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
	linux-amlogic@lists.infradead.org
Subject: [PATCH 1/3] dt-bindings: gpu: mali-bifrost: add the Amlogic T7 compatible
Date: Tue, 15 Dec 2026 10:36:09 +0000
Message-ID: <20261215103611.49320-2-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215103611.49320-1-tanure@linux.com>
References: <20261215103611.49320-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_023617_767804_5688D38D 
X-CRM114-Status: UNSURE (   9.72  )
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

The T7 has a Mali-G52 GPU, like the G12A, and needs the same Amlogic
power-up sequence in the driver, so it falls back to the G12A
compatible. A T7 compatible first in the list lets the driver handle
a T7 difference later without a device tree change.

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
