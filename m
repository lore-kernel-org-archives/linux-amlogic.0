Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E939606A31D
	for <linux-amlogic@archiver.kernel.org>; Tue, 15 Dec 2026 10:36:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=awoX8Mlm;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=aNP/Vj8u
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=AJTtEvg/KMNBa87aydA9owyV8cQuYUrTZeMtGHUaUt4=; b=awoX8MlmJTf+sollig4V0+UAsB
	NcdUpu7P32d1kmjpvaMXJBgUbVTfgyShDp3Bdh7E9kacWETSrH6i9204N3q+pwVnext1qVG7izEgG
	9cvThIbQ7nOORWDvqK6W7VLGA6oB/uCgeoGelA9yf0+BjDJvA5PPpov31ywSTHf+PYaZaBW3bOU+H
	B0KaqEM1+bb3jFhyQG8L4UuV5OKFYQykVkMSWS95m2pPok84wvtAB2om/Ud9+FhnDtkVlUFP+F5UX
	hpFmOLY2TNvx1JB3W3ru+ptuhQpfiegrXQOs1nEVDtUosrZbYfw+hHWA7qO3I2FBz0TdwxbGjJNdF
	1VA6rHNw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdPtc-0000000ABBt-3S4R;
	Tue, 15 Dec 2026 10:36:36 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdPtO-0000000AB0J-3LU7
	for linux-amlogic@bombadil.infradead.org;
	Tue, 15 Dec 2026 10:36:22 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=d7LTD2zzCX//HJF6ZwwkrYDl9u8yPNCFY3bTxnq2B2w=; b=aNP/Vj8uV3BOAKA+Gl08Gclx0F
	QubJ06rCqROVjVJzi+VdtMhYjF8j0WFc3SMW3OX+SrniBRIrrWOGQL4Pb8qWiwRF2Xz+ytffsBN/d
	s3u0sFP02wBcwjTIHce2bz3ZS5gbebV5TeHxAO3p+Ka+EUqAY75fNP729NfnOpm2JyQm91ZDYhVSX
	CKgcltveGPUBnFP6GGe+Jbwk3f0W2CHXAtU/MuS0R/ZlWnuEl+V1WSUEfIKZiaHfMKa8GpUN2m5Sc
	QepZ5fLR2DA+f5dyV/I5AyqR6azp8ecHTAF7Zfn9/H4ON5F5R6Lcc2o/bhTW482TzW218ey9H5YdP
	6STBXkZw==;
Received: from mail-wr1-f53.google.com ([209.85.221.53])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdPtM-00000005VDP-05Fp
	for linux-amlogic@lists.infradead.org;
	Tue, 15 Dec 2026 10:36:21 +0000
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4ac109a8a12so382268f8f.3
        for <linux-amlogic@lists.infradead.org>; Tue, 15 Dec 2026 02:36:18 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797330977; x=1797935777;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=d7LTD2zzCX//HJF6ZwwkrYDl9u8yPNCFY3bTxnq2B2w=;
        b=LIqzylFQWoQFS7c6vkI30dB0524puXCVchtsOpGw8KIGqxZ/J68eEROwt4zcwY2Uc1
         xwHs7U58CqUZt4cuvzZcGqF7yvt8Gw/fLaSw4hn/FL6Qbbljc7G4vYejniCUPkuI/VpN
         yidg5cD/MUSjw1vIyeXxJaK18f7qqVvjGaFEuFxTFax82zefc0Rw0CZX6OKq6ewogHjg
         d8S2d7XlYfgQ5RAwDVmdSjDgS7qFD3TDyaEGFevio6bMaplzzBzhZ615vlNH9yCZnzdS
         MStYlw46ePxQcDvy4C6qS4LqgWvMFr/P8e89P+XLKx5YQmdfiCyRoGSrxseGellC17lf
         obrQ==
X-Forwarded-Encrypted: i=1; AL+hErFkpM9//+9Pc5DWU5v5U2Q07UH6i6tsdowNYniVqfOYg8OSWowMq/CFZ3vk/L2qOiJB9xJt1cfhrGtGt1Bj@lists.infradead.org
X-Gm-Message-State: AB4q+uH0dlI36m0tJgTx019OAENl5LTEL5yOq/G63SkkrBq9ALBih48z
	Xkj5zm7y4IrmKzoR6baEc8jXDE6VqtmJnKBJHIm9GT/kM4cphYqNYITQ
X-Gm-Gg: AZFdTZetSjFEJihJ22C0c5xmnv/tyZ1bvNtuGBZlU8ahmd5+ubxWNZ56xAEKHi2TDd+
	Sbj5fdDVElQuP0VuWYJZoaOGXM6F/xoNeOPu5OY9qtrVf6XUPeTJm9wK4jc0/gzL4dD2Ul51vIU
	7IT/P5oPk2lYETp9Tv1egq2wiJKyfQ3EtcByQASXliGoqGIr0236NGnLmktFh19I86NuviaM7UO
	LexshTBPgHfopd9rmxJus8UE+v0Ir5AyEkGKfC0MU4uWPSIKMOVUKeFz1iJLbl4fHTRzYrdV8FO
	yOYl0sqkST/t+1nhc3MfBNkOq2I6dqKImvtrXS6TirzL6/vqwskl23FdmT25xmQB//IfGOgmAI3
	UPbNfHnEIqVqHTrGyBzf6pdKWZJcAxT+P5yMj6rSki+6uv5/5Ms4a3IWAT7DqlRGD/or1czOAwM
	IBkVngZf4mkrDNb9Y6uYtvA9DAVbiEqyG+VDJSjIycHUU+iQ51lQGwASjzs3BXFaS9/Z9zfNw5P
	+Ogzk6YpYXjK8X0wmtE+05sgfCDMFIbzRDonokhrb+f8paCH0Jx8b/q23B9j4nI3eINz4qqwt+X
	BSg2GcG7/FyXTEUx4OBLqlf0GVUWvP/mA+3Io2KZH1r4rtuFLHb/y80CuCJNLrGWvSPe4wmp4aN
	0DJBLTZobqKmCvQP64+HLMPqs
X-Received: by 2002:a05:6000:3c7:b0:4a7:518f:bec2 with SMTP id ffacd0b85a97d-4e92496ecd0mr3034441f8f.28.1797330977207;
        Tue, 15 Dec 2026 02:36:17 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e977cf782asm2611452f8f.6.2026.12.15.02.36.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:36:16 -0800 (PST)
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
Subject: [PATCH 3/3] arm64: dts: amlogic: t7: khadas-vim4: enable the GPU
Date: Tue, 15 Dec 2026 10:36:11 +0000
Message-ID: <20261215103611.49320-4-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215103611.49320-1-tanure@linux.com>
References: <20261215103611.49320-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_103619_995171_7FF7942E 
X-CRM114-Status: UNSURE (   9.55  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: 0.9 (/)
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

Enable the Mali GPU and give it its supply.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 .../arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts b/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
index 91f81f7949bf..7ebd0cbac227 100644
--- a/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
+++ b/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
@@ -337,6 +337,11 @@ khadas_mcu: system-controller@18 {
 	};
 };
 
+&mali {
+	mali-supply = <&vdd_gpu>;
+	status = "okay";
+};
+
 &nna_thermal {
 	trips {
 		nna_active: nna-active {
-- 
2.56.1


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
