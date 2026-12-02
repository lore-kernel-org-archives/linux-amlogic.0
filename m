Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96C5D60A6F59
	for <linux-amlogic@archiver.kernel.org>; Wed,  2 Dec 2026 10:11:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3iwum6ht;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EM3luuqA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=pRr7Rx8EYB9w/CG1e8rtDeijxB0PY/9W/CxsCB1XDmI=; b=3iwum6ht5wyhtIZQrj6jDRFC+u
	fROsHr0enwhumOCKzMk5l6gwD+zeKq0PM4bL4LrFtmEcfiJY20KAanFApd+FX7SUnhFmwwbxMJE81
	NMOcCMfUqwxKg6AIrcU3qWnSgQWaEmf42t+giYil1i+1olvpVsA4gXpTUACATFZMFWA4XXo4QOOGX
	S//qtkNutd+uon/6NDEhZr8ixN8ppdgjqdr0+o5IQeyCCBeccjyi3CYlZHiOTqTnmXeF2nXj6PsoD
	5ZEi9WOK19ddBqKmxESuL9n4BIOrBkhbcok3yp+b2xpDSkqS4aacPK6QZZXFu1kDADBi4r5p3SM2b
	RS/JwPYw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhIt-0000000B51P-1Ngb;
	Wed, 02 Dec 2026 10:11:11 +0000
Received: from mail-ed1-x536.google.com ([2a00:1450:4864:20::536])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhIi-0000000B4eI-41lz
	for linux-amlogic@lists.infradead.org;
	Wed, 02 Dec 2026 10:11:04 +0000
Received: by mail-ed1-x536.google.com with SMTP id 4fb4d7f45d1cf-6b167ffd132so19974615a12.1
        for <linux-amlogic@lists.infradead.org>; Wed, 02 Dec 2026 02:11:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796206259; x=1796811059; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PYfXYYSkhwX9V584WdGQVip/bOM7000B41l6RGF+SDI=;
        b=EM3luuqA/mKB0F48mQKeznVF2bPiKiGvVmqi6laOe1cXtlrQrcQIs0RHFARqfT8uil
         cosDOvifi11dMQZzB1C181QaNCOsgicu2TlpnFbQwgL3qm9uT8vqO7aWzpYoRtCwo5AE
         OLz8HgqHfSUcizRiquOc8CSbanvgiOkTdKaFLXC59DclQ+oSrLjWcm1XP0d3G1g+vRVL
         M4T3WcWKmzDxnsvhI0fc4iO2LhHS5YKxXBVb7cJDnrXPTLmFMyhNkRidDRICtPr0cVIy
         SMDolSYrzAUGeP/bEKjJ/CSEmbagj1+Z/f7oEHcnIY9serqZZHoRw2gfp85g/1iE+kla
         vxlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206259; x=1796811059;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PYfXYYSkhwX9V584WdGQVip/bOM7000B41l6RGF+SDI=;
        b=E+wwuLWz7kgZZvOpccId13VF+6797rXTnV4YmhdAPIfQxWaXzNjnKMNJJMAzLuk1xa
         O52jMX/358VpMu4vx8kYZakZhTUlWZqtXqEju0p+MHg0sGQP8wv021Db56FfT2XKiUiA
         IhLCEpuGDQdfwnhBIGIhA6ViWoIkrffzdSouSwb6RXtL8zW4PugFV8P4QeGtVW1O+0T3
         jRZjL3QlbCyxtVSEuP9iub12be8wCb9h/d4TUngSzRfG3mP7Rs0Gvfmd1Kto84SmNHEP
         3UykXOkQo8L3MeBCO0j+hZsxbJmv7V8iPGpqwucuZYggU+5kPAhob+ekOukFDLAUGvd+
         yKrw==
X-Forwarded-Encrypted: i=1; AL+hErHH1Buj7OhJqyQ78452EfbaDs5XTGTeJiuvxvHvPcIlswd84MDWKByIAS39sOj7BlIefJn4ebsgPK2R/t9H@lists.infradead.org
X-Gm-Message-State: APuU4Z/wVh6wXXLB7AsY4jnTtBQypSnXbe1tBivZJuto0Uc8ZuAZpNcK
	UaZLazrAGYz0qtJq9TiySQQLe7Hvplhu6caKVdKGQqsvlb/V8iynTmSfdfU1HqlW54s=
X-Gm-Gg: AZFdTZfTr2sJs6wzPlYRYSNiXlv8ZIj6WG4b/T+4c2zfjvO61VokkGHpMSmpXffw5JO
	D7eC6x7VhT+I5h+7YwUsrR/0chV74xVmiZE21iyYvHajeE/oHkdLvzN3kQPSvW+VJb7Y/GH4glO
	lMj2TZ0TEMoI+6nqWVkWk3l73D1c1lxWVLVG0oXz3giEik58JVU5C6pc0YpSR5tOzQSWewCeJ0t
	p3qvGZx/4LzahVBwgBbJQqSJRyWfnmxNxR3k8WLhD2AX83hGjyrW9aVIJptccqqFOeK9S6o3nRv
	xsMiRxuYCT9UZQOSknNAmYkDmJfLmSnGAdKT8ZcvJh76U4MneBY9hDMSomlNSL2vJ/WtG2W+WGG
	BKgIcZPGANS2Gxtx0oVoItHlw1255aaK0ssbZfr1P2dYzceivUuiVGF9N476TPKDcSZHMLh+MXi
	QWzBczbmK5SRABjchZyFwqjiDxxCf4aQGccW9qj2zcGv2A4hpZjATczJcxsexpbwVV8PPAzS+c+
	nemH2U8sH+qp/U8pplZvyzvxUBDdfjMk1RQaCiPYYXZPsbfXLxkASeZ/P0UKtmKL5mNqAyyj9qC
	IRSP6+f8VJyBtajBYSmDdmrbfRZnxBiEDWyu3+pXJSIMBw==
X-Received: by 2002:a05:600c:46cc:b0:4bb:6f41:399f with SMTP id 5b1f17b1804b1-4bb888236a3mr822567665e9.24.1796206247843;
        Wed, 02 Dec 2026 02:10:47 -0800 (PST)
Received: from localhost.localdomain ([79.117.198.103])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88402ce9sm899268965e9.0.2026.12.02.02.10.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:10:45 -0800 (PST)
From: Jose Nieto <jnieto.alaber@gmail.com>
To: Corentin Labbe <clabbe@baylibre.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S . Miller" <davem@davemloft.net>
Cc: linux-crypto@vger.kernel.org,
	linux-amlogic@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Alexey Romanov <romanov.alexey2000@gmail.com>
Subject: [PATCH v15 23/35] arm64: dts: amlogic: s4: add crypto node
Date: Wed,  2 Dec 2026 11:10:24 +0100
Message-ID: <20261202101036.116145-3-jnieto.alaber@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261202101036.116145-1-jnieto.alaber@gmail.com>
References: <20261202100714.115460-1-jnieto.alaber@gmail.com>
 <20261202101036.116145-1-jnieto.alaber@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_021101_217813_800F557E 
X-CRM114-Status: GOOD (  10.40  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Alexey Romanov <romanov.alexey2000@gmail.com>

This patch adds a crypto node declaration for Amlogic S4-series.
With the Amlogic crypto driver we can use HW implementation
of SHA1/224/256 and AES algo.

Signed-off-by: Alexey Romanov <romanov.alexey2000@gmail.com>
Signed-off-by: Jose Nieto <jnieto.alaber@gmail.com>
---
 arch/arm64/boot/dts/amlogic/meson-s4.dtsi | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/meson-s4.dtsi b/arch/arm64/boot/dts/amlogic/meson-s4.dtsi
index 2a6fbd530836..de173f40e15e 100644
--- a/arch/arm64/boot/dts/amlogic/meson-s4.dtsi
+++ b/arch/arm64/boot/dts/amlogic/meson-s4.dtsi
@@ -71,6 +71,12 @@ xtal: xtal-clk {
 		#clock-cells = <0>;
 	};
 
+	clk81: clk81 {
+		compatible = "fixed-clock";
+		#clock-cells = <0>;
+		clock-frequency = <166000000>;
+	};
+
 	firmware {
 		sm: secure-monitor {
 			compatible = "amlogic,meson-gxbb-sm";
@@ -621,6 +627,13 @@ mux {
 
 			};
 
+			crypto: crypto@440400 {
+				compatible = "amlogic,s4-crypto", "amlogic,a1-crypto";
+				reg = <0x0 0x440400 0x0 0x48>;
+				interrupts = <GIC_SPI 24 IRQ_TYPE_EDGE_RISING>;
+				clocks = <&clk81>;
+			};
+
 			gpio_intc: interrupt-controller@4080 {
 				compatible = "amlogic,meson-s4-gpio-intc",
 					     "amlogic,meson-gpio-intc";
-- 
2.47.3


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
