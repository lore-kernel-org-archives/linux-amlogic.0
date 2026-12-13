Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13676606A690
	for <linux-amlogic@archiver.kernel.org>; Sun, 13 Dec 2026 10:06:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hbBrICol;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=nFQZMyUK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=HE98+9Px1ZIBl7ikKmTVfKWYi8m7E+RH6tmIGXcvDP8=; b=hbBrIColms6ARDtxMuwJexmeR2
	qvNVz6yzd+ruJ5zX8UMyIFqoB3lcfmUcbYS1gbism9s9eD3Gs5BXXt2iotN9mMrkm4uf8AcB4y7sv
	Xkg+smETiCo89BXxGoGl0vC+CYSuGbTkdz2aLhHmAkEc59CfkhX3VR5tKdr4BcatB032K8OZ+WXFc
	fXg9bhKuZfVvyPrFpWrs/H0mWS+xypWAdKu/3XSea3q5YVxipWpOeUUuTK8XymSNLN0poAp5sHemP
	BN25Rl4QY+BuVXut0LrVK4rLC5wXw1A04tO6LkTmJij/Ltgyp3OhqIWb0obb8ahrTjx+QbE/BJup2
	lqrDgrRg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcgT2-00000004Xje-2uAi;
	Sun, 13 Dec 2026 10:06:08 +0000
Received: from casper.infradead.org ([2001:8b0:10b:1236::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcgRs-00000004VrY-32Mh
	for linux-amlogic@bombadil.infradead.org;
	Sun, 13 Dec 2026 10:04:56 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=CZQUhN9TkjkUit1aIVub8JdXJn7w1FAWqYuRj9r/ZU8=; b=nFQZMyUK2NOvGKoRrMoPOH8KnC
	5vi8/AJMeKPjvROETFkXsUHFHymIkW20ojSHwMYQxn3OPID2W9QJ+UtML+zz8Zcj4xaIIv/Ns9WIW
	nR12MIU+MRHSddetynsq89YgFY8gslVNgTpHW+HZhGs4FR4jhp/2BQHor2CqRFSJasl3VGOP34Tv7
	mwQkt+xqUsnpm1EV8SZrdrU5GgHTJPpEOm2fNs+ijHdzJTMYRK3B/57QYOW9sOWrDqrQ2W3IEDX3z
	d1VR9rracC4ghmF9DBr4NwDAB4ht7IEeOzfn0lPY4IXX9PYOgCmt6EKiIKClODYwvTa8dZ/30qRe6
	LqXqqhPg==;
Received: from mail-wm1-f41.google.com ([209.85.128.41])
	by casper.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcgRk-00000001VMt-1j8D
	for linux-amlogic@lists.infradead.org;
	Sun, 13 Dec 2026 10:04:51 +0000
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4a35a60499eso18829765e9.0
        for <linux-amlogic@lists.infradead.org>; Sun, 13 Dec 2026 02:04:48 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797156287; x=1797761087;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CZQUhN9TkjkUit1aIVub8JdXJn7w1FAWqYuRj9r/ZU8=;
        b=GdcxlLq7RsoxK+w1faCV1SD2kHx03n216tFK0XYdT/7IzSbkO9bhZwk2KNg2NFbJIJ
         xHfrMWqlVPuHUcFqyi0hI37TGejL2xVXbBstdbaeuUfPi3qketsM2llFjbnRm0TkBBQq
         4vnYQBWhSRgD7NrONoewLhnmAZkNMvHnvL0/N927sVjXvRmlVR+F+YZsagBwcRXSsQ5k
         jG/WTUUObbWyABLMrGhK6e9Rd87+MJ9pa2Ios6f4BkmkAd/B8fm9SbZ4x16qeaR1i9QD
         Xhbn3ZBEEMiPkZwNneIFtHacK5p+qzvjGOtMipPmC4XZKWKQvUeWIXNajtHRqev0SI5P
         5lgg==
X-Forwarded-Encrypted: i=1; AL+hErHp7ssQ6w2Dg7aWtYRi4vdoucxmU3+KoShLp5Bb7//XQjfMyjfdAVo92WiSOaUgAmGTlwpOLB/lPeF+XZtO@lists.infradead.org
X-Gm-Message-State: APuU4Z+Y9Ji2bO8lEawVcIvGqzwSjxzo2OON7mG/0XRpFJ5Y2MRa65dC
	rleiE4oHYvwA+SDJxkVlp+eQWlRkgG1V3xzgS79mtG9gDY/Wi1ibsWy/
X-Gm-Gg: AZFdTZd8EI1zta/awsZueBwcCG1JvyRphDBsg9jkY4mxwbeOPsVnoR6nM6FT93VJ280
	dHj7wVm7lZx68o7apettnTgHdLhbnSvDWS0NLAp7nuYFJ0m/++9qgykp39yeMMf3JeCyW411Bdu
	hOniYdHMHSi9K59YyEImslVWQv7uumidFfE987rmO4Lc7V/r27oKcYala1x3JbMXOvacaxjWq7A
	WesW42hlzJxiCu0+XD2mm2mLkcIJXsc/QaG1eiZLTi2JiYt/8gj0ZhYmfmu5ET5tcy6/PM0a2Qf
	PAaOpBt++RougRCa/nzpPnsJNn284Ab672K8C2d0RK6jrfrNvXjxoOahY7TOLUrsHvvEt65oaBd
	qtkKzNf8Ao+PvWmx151/W3HR00xQQcDsFUZPyivnESnAnUpdd8LiSeCNWON3lW5QQGFwcP2neC6
	m+JLrIdVtyZUbU+w+YdvL9ohBjnhJ9sotMNQSNUpscUxY1XOrVUnLOUSkBzmnLK0GUDvEqEGnuN
	QsOoEesbk9zcEfq3wte908+rOjHEpokpE1X6C8cENoQ8ZOu3CVtK6nwmufPfOmnmZ/X1GUwgYm/
	UjL9lYulM+T6ZOEu8Y+HtQtMVSgSnZOV6J9yJrHYK0w6V3eAsUFRxe7TGtkvc8K1ufqI+8lqonP
	Am9HBypO6Vdb9lVhu9QdRhCkM
X-Received: by 2002:a05:600c:4513:b0:4bb:e992:1ddc with SMTP id 5b1f17b1804b1-4bc368de066mr57707975e9.31.1797156286957;
        Sun, 13 Dec 2026 02:04:46 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ba3e4sm195143905e9.15.2026.12.13.02.04.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:04:46 -0800 (PST)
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
Subject: [RFC PATCH 20/22] dt-bindings: gpu: mali-bifrost: add the Amlogic T7 compatible
Date: Sun, 13 Dec 2026 10:04:19 +0000
Message-ID: <20261213100421.907799-21-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213100421.907799-1-tanure@linux.com>
References: <20261213100421.907799-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_100448_486899_C7981406 
X-CRM114-Status: UNSURE (   7.72  )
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
