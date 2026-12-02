Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B22AE606A334
	for <linux-amlogic@archiver.kernel.org>; Wed,  2 Dec 2026 10:11:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XduFLZrW;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NPUwOcuS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=gsTdQeKoJE/wnaB5Vm7oC2LQs8gFipYZh+3629Dz8OI=; b=XduFLZrWL9IUqiQQNoIvxtObQw
	2tiwZiH4HtBjfSiMtmiQtGG04aNmMLcNvm9WU5vUXXPGQEA8w3Werfe16OM1ZbGBuKUerAoRsyT7Z
	v3XSnWpiwNAyKYutv3o8wNWZH5z49AUzUTad2XkrrRc1Lhjm76LbKekNux+jjAO3in9dPch635HYb
	p76VU8SkwLg8P9o+gyh8rJaMtrFuNzxWYlgqoCm98LJOzDb7z6q1GgF2zqPRELeSxzWp1dACeiTqu
	Tq5jKisSo2mMt7PVUMWI+6xVWwY1MeYgOCkfyl5g+kDjwzmUDO/eAmh7l8tUtIuMxLtXtQJJEIqVV
	QRESI/Rw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhIi-0000000B4fi-0QjI;
	Wed, 02 Dec 2026 10:11:00 +0000
Received: from mail-wm1-f53.google.com ([209.85.128.53])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhIb-0000000B4Vb-34rN
	for linux-amlogic@lists.infradead.org;
	Wed, 02 Dec 2026 10:10:56 +0000
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so119671325e9.2
        for <linux-amlogic@lists.infradead.org>; Wed, 02 Dec 2026 02:10:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796206251; x=1796811051; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ChZ/JMCFcZTJqBMEEHrccIrklqSJdnYqQGQzws3XOfI=;
        b=NPUwOcuSljL9wBCaxk8XjhufM5/amD/G9IocyS9RzmCvyWUemoyz35PImJN+b5QEOI
         2v+P9Do6hKUC941sg3AGrpxmYsXAoHuuyMUsk8jwsZh2ox2xBqlIdNsUMWEQPeSvLZ6J
         YtnnT0EZZTYsZt+dIfWu4Vj34akBwVTxtW5Z6EUbUeA1KYDm/6j5rlk/DbLs/ADR9DKm
         lD/huj8Bqrh4R3acoILF8zoRr8FZIxI6z8n1PiXKI+JQmVDIfzG8Jy2N30YLHWkS4TJy
         +APQi5rGvmW0rhP5UhlKp+sZqAqJ9oGeeoBBfPPW3FrSgNsLbouF2rmAskRuNqxF2zV4
         aU0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206251; x=1796811051;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ChZ/JMCFcZTJqBMEEHrccIrklqSJdnYqQGQzws3XOfI=;
        b=G+DkZJIVRUfaUCcNgmnxqBdn+JRG4FktNVzPupqK/hqj8H4ykjjB5A3KmMnuOBmi1T
         UBpOIIEe7uuilDRGB3NmNFF4s7bs3Ux0dn25NPKEfrJU+TRhD6GKiu3OtEoR5a32ThVm
         IZhXVnDolpuZfDVkuW5+NydW7vhc7MBoQDUcxK3hsIYYqt6Rn40Prxp6aRtnPhuA5bdT
         yMUtj0QNO2MMAU9cVbKjqoFFBMksA8ave3Qpf4hRHLbVrSriF75Z7RjHDQ1owbyT74AY
         UOIW0YITw9Ayy2JtjcNfZTvfEFevJRSZnzPDoQj/S3ikv9YJWPTv5+TMscmyc37RlRSc
         uZpA==
X-Forwarded-Encrypted: i=1; AL+hErFX5P31D+uRF9RCtCOfIVIG+4iXJzfPxa+uHlUfYNTLN32ikaGWsjWH3/2H30Jt1ufgomMqhD/FXsx27et0@lists.infradead.org
X-Gm-Message-State: APuU4Z/nh0TnIhgb9O/ZzMgvqIOJws7DwdwDkdnIDh/amx3vCXIrir9V
	Nt+CNxumOlFeBB8dXcS7kxf7UddtUgR5lh7//J8URVAcZqfMDvMh3vbJ
X-Gm-Gg: AZFdTZd3RM1qN25vPF6M6OosGxu10P/1UAhM3kx1J0f6MTA6pOS2lA7Ttc28ZhE1ZQX
	M9M+1LXQgzxb/e7tIKCxnpMBHEO92CqvsWjIUtIHaUkeUkdWQ1x8Moxz7Jh5DUNFwgpy8QvMYIi
	LtuEZsyo0HRmvwH0/o9Mqia9j3L6thwVFDD0mXzBnJM0tccPUImNVevvOvn9oziloiSPHh0bJsx
	ANpQQ+z3OMPQ/xxP4QGl0I4auY4aNzKeGpPlKUVKIRVD3H25xtLoxUbCj9PtHWI+Vh9DR5pIaeO
	TV1QambJ/4iT5lAuKNTHKz/fonI6pvHAL+E5gACtYURrsG7G7+x1+5sFkpkS8PSkYMwYLiL3b1Y
	y0r2ZAxgeCWC63WUVdUo4CdmLF6ayzJt5/KSxXBhpIxCSXATGdHQ+mISdhOPDtnA3o6MGvdB+Ft
	Ne/8GKFxS/sAREco3qe8svEjCuHcBbrcE6JH5K8sOFj5lg/26uqXSXSSMWR43vUKgZyQ0FzGSHA
	D8do/fTCAXxe8RmJRAUgwfMKssUqNrWyrRTietezl8FQ0ff+W8qUP+sTUWXm8IEfKx/ojIRX1qd
	XkihEJFeKDOTQ3GsPx2r6iChNxzKo1mg47Uiozw4Hqmo6Q==
X-Received: by 2002:a05:600c:4e0e:b0:4a1:da58:1ee with SMTP id 5b1f17b1804b1-4bb88938dc9mr829181645e9.31.1796206251468;
        Wed, 02 Dec 2026 02:10:51 -0800 (PST)
Received: from localhost.localdomain ([79.117.198.103])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88402ce9sm899268965e9.0.2026.12.02.02.10.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:10:50 -0800 (PST)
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
Subject: [PATCH v15 25/35] arm64: dts: amlogic: axg: add crypto node
Date: Wed,  2 Dec 2026 11:10:26 +0100
Message-ID: <20261202101036.116145-5-jnieto.alaber@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261202101036.116145-1-jnieto.alaber@gmail.com>
References: <20261202100714.115460-1-jnieto.alaber@gmail.com>
 <20261202101036.116145-1-jnieto.alaber@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_021054_034142_F7F2539A 
X-CRM114-Status: UNSURE (   9.25  )
X-CRM114-Notice: Please train this message.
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

This patch adds a crypto node declaration. With the
Amlogic crypto driver we can use HW implementation
of SHA1/224/256 and AES algo.

Signed-off-by: Alexey Romanov <romanov.alexey2000@gmail.com>
Signed-off-by: Jose Nieto <jnieto.alaber@gmail.com>
---
 arch/arm64/boot/dts/amlogic/meson-axg.dtsi | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/meson-axg.dtsi b/arch/arm64/boot/dts/amlogic/meson-axg.dtsi
index 5b8ef98f6d03..e755a019b384 100644
--- a/arch/arm64/boot/dts/amlogic/meson-axg.dtsi
+++ b/arch/arm64/boot/dts/amlogic/meson-axg.dtsi
@@ -321,6 +321,13 @@ ethmac: ethernet@ff3f0000 {
 			status = "disabled";
 		};
 
+		crypto: crypto@ff63e000 {
+			compatible = "amlogic,axg-crypto";
+			reg = <0x0 0xff63e000 0x0 0x48>;
+			interrupts = <GIC_SPI 180 IRQ_TYPE_EDGE_RISING>;
+			clocks = <&clkc CLKID_CLK81>;
+		};
+
 		pcie_phy: phy@ff644000 {
 			compatible = "amlogic,axg-pcie-phy";
 			reg = <0x0 0xff644000 0x0 0x1c>;
-- 
2.47.3


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
