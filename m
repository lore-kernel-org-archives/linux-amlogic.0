Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C27C6606A690
	for <linux-amlogic@archiver.kernel.org>; Sun, 13 Dec 2026 10:04:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pysTV5I8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=H2fq9KupviCN62DYTQrODGcHSgL0wShUCulqn4cV9zw=; b=pysTV5I8YS5MMnFr1nc1TZQHBv
	BdFy3QUKA0iEYdYsnCz92tygeK7ATv6kMQemzJQO8RazNTqetLecXpp/DAz8X07nnsVAfXZeVwcIx
	qwqTTpcp7ny+KOqBJd6mtmI0le2nkRnEPvg/30m7lMVcuM7XXh0kzoSNYMRdLGM4ydK3Hscj1j4zX
	EUKCG7BmKiYUa+eyl2xVI5b4yVOIIYPoTlSn0RAX/P7da++e7vkMlWZpp7g7gU1hQfoIUdK5xpUSt
	1pNOcqsmXfbvelY6Nfbju1wpxeVV8dWYPOSS3yDPhM+u0TBDGxPvuEluRYFXTAADPlB+Pdsub2bFZ
	yPFS15mQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcgRZ-00000004VOE-4729;
	Sun, 13 Dec 2026 10:04:37 +0000
Received: from mail-wm1-f51.google.com ([209.85.128.51])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcgRR-00000004VB8-1Yny
	for linux-amlogic@lists.infradead.org;
	Sun, 13 Dec 2026 10:04:31 +0000
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bc28257948so20861325e9.3
        for <linux-amlogic@lists.infradead.org>; Sun, 13 Dec 2026 02:04:29 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797156268; x=1797761068;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8Vv3oRhl54y3SgAY0u9sCOhPzhyrqZq5hWLJRPe8cNU=;
        b=sNbEYdCqh+7wMNceaa51lADbpjUbUQiq3HkP/owvYOxAfWYrhE8K347WQWsLUO1yUO
         eDLnjAq74+7k9fWf5bNghmJMEu0YFf5qhx4Ki1KBH4/tuAfFojLgoCDCUqvVjmFD6JAI
         7wB3LAXFTGfq+RNLT9CU+3xAoBBzDkT+u3pmlX6qXoNNOp8P0IgcMposG9+lWbbOsdfl
         omYc4VzJ2RQy6QcCL0xPa2xP+7EaNHLc/plsapmcKdICNEcocTLuKptbQ2Sf85/WL+fj
         Q0TPSEi3MXRug4u+2hrAMvaqXbREUQxTHRJ91j2MseX/5rSPf37e5wMzprDREKo8IjHz
         JFDw==
X-Forwarded-Encrypted: i=1; AL+hErGJp3wLncw1dtD4apeEpYrI8Kf1sobJVpNsolnC8zePKIEKPeYaff+WJWS/tZTcg8cfgEs4/3AaXdqbQhXl@lists.infradead.org
X-Gm-Message-State: APuU4Z8r9RcouPCX6bynhGccwUDkOVf9B1Qqsv/TizYKnxBTCVkLISQX
	TRoy9u2Q3zB0GMEIl8TblvCgKm8C98wNzh9J9hN8n5UDuz+9edVW4Fj/
X-Gm-Gg: AZFdTZf9CuED/1cGRk9SeBiELWt2bdosHpHotqA5m7wiyrO9QaOERSdySk36quIRM+s
	5LByNPvPxhzmLAqfO0aFb3LRtc/IwIFXisu2ydZSI7LLlwe5kZhEthmlEfhdSIZf6JnCilTYeFi
	g3cCcloGsYxHMhqs3tAcK0kNCXqDjtxrwLWd6/eleQwt9cOMBPB1ztbEXvEYP6ln3XPBvmYgub2
	Mzua9GYN0uEYsKu3QMV7FJQ+okOWrA6XNFf0ZEfUPi9I4cvSLurHBjcwA0R0MDiSvFnR2xHv6fk
	6zO1jWx0n+9xzjnSCPfHzNFDLjZLrYJoZ79eSwYmtNRqZpOS50qmiyxV3lbCUJjb3GRvxvPfD+O
	ITIfVeN9ksfxjWwcaAKAOomrHdYyEagqaXgxvvc96GEI/UFZBU7wij2WNZViwdahgICaZyPFiEY
	Ndd/na/BBC27ejaaDDvC8W0JF/EenohFIYzOlAavdcHwgNAapDFZbkGHyx4vnxrE2ypr7WlALsL
	EU+fVuz+mPAnuHyhYtMq4pnEAyU/fiNs/37+DqsF5yomeFtSWNPFjjvq/+U3Z91zHyd/SqPQr95
	Fupz+KetwUOEZZatt5e8oadglq1h7WZs+dWpYSno3YTlihKtHNhvjdyncW56OnWZMhZzlmstRJU
	WPV1hKKMoRKjoWhZy51D4IOKYYFR8WIGJgwXX7UsYFLvJ0g==
X-Received: by 2002:a05:600c:870c:b0:4bb:e25c:ea10 with SMTP id 5b1f17b1804b1-4bc350790a1mr65584685e9.32.1797156267737;
        Sun, 13 Dec 2026 02:04:27 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ba3e4sm195143905e9.15.2026.12.13.02.04.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:04:27 -0800 (PST)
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
Subject: [RFC PATCH 02/22] dt-bindings: mfd: syscon: add the Amlogic T7 system and power controllers
Date: Sun, 13 Dec 2026 10:04:01 +0000
Message-ID: <20261213100421.907799-3-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213100421.907799-1-tanure@linux.com>
References: <20261213100421.907799-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_020429_424470_9EB84CED 
X-CRM114-Status: GOOD (  10.08  )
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

On the Amlogic T7, two small register blocks hold bits that several
drivers need. The system controller holds the secure enable of the VPU
video encoders. The power controller holds the memory power-down bits
of the power domains, which the secure firmware does not switch.

With no binding for these blocks, a driver that needs one of the bits
has to map the whole block itself, and two drivers then own the same
registers. Document both blocks as syscon devices.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 Documentation/devicetree/bindings/mfd/syscon.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/mfd/syscon.yaml b/Documentation/devicetree/bindings/mfd/syscon.yaml
index c8bf46035913..5b811d0fd832 100644
--- a/Documentation/devicetree/bindings/mfd/syscon.yaml
+++ b/Documentation/devicetree/bindings/mfd/syscon.yaml
@@ -41,6 +41,8 @@ properties:
               - amlogic,meson8b-analog-top
               - amlogic,meson8-pmu
               - amlogic,meson8b-pmu
+              - amlogic,t7-pwrctrl
+              - amlogic,t7-sysctrl
               - apm,merlin-poweroff-mailbox
               - apm,mustang-poweroff-mailbox
               - apm,xgene-csw
-- 
2.56.1


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
