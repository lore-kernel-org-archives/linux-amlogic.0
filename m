Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3FED606A68A
	for <linux-amlogic@archiver.kernel.org>; Tue, 29 Dec 2026 19:43:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XovhT+Uq;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H6Qpg03W
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=7gzrmlUxcKOqTgdXQfC+KYd5kvAZBMm7s+hbycY9l+M=; b=XovhT+Uqo5wV6PbQKusJ/6AKkH
	FgaIjlhP18SHyt7RvIfxVO8JniePV7T/Kg0S5Q0Y1cdftpDO/gALtB/ISbhoGt/P7XAMV5jHvAgsJ
	lR69EXqQNcAwMm3nd/UUfWhddH2kT1denE9G4uy9cYqnptxIRfYCnQuPPjXdGEw6yop4WU0rmbpZe
	jNLJX1S617BWGU5q4PWsQrcsYTB2/dbiidHSfOxmw5WeJnbm3j1sfj5SwpUk1DuWTtHPN8dIGx+7E
	jaIK3S05YX5RMQ74y7Zz+fdMp1MJPUGFHMxnHlxIligJSyUzqCRXIwbhbeWLaKvD84b9t3r5ehr5I
	0kUpdQsQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xid68-00000004Uih-0dDn;
	Tue, 29 Dec 2026 19:43:04 +0000
Received: from mail-wm1-x32d.google.com ([2a00:1450:4864:20::32d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xid64-00000004Uhx-2dVa
	for linux-amlogic@lists.infradead.org;
	Tue, 29 Dec 2026 19:43:02 +0000
Received: by mail-wm1-x32d.google.com with SMTP id 5b1f17b1804b1-4bcb9d0f8c0so47041205e9.0
        for <linux-amlogic@lists.infradead.org>; Tue, 29 Dec 2026 11:42:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798573378; x=1799178178; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=k3bOsYPdKci1t+n0bsmD0I/H7T2UOPmmouHd7Kfq3m0=;
        b=H6Qpg03WQlH/Em7YTpx1NRKiYRtR4GzajbEFrJ7Ya+EMhqCGuyBBCh72xNSnXiJT9G
         ZcQUk/7fu6s7MACEpg69/jsZC99DGkNHe+z/wuj8KqW3pJVDbzhjH0GZzwJ+Q/QerSnG
         2J+LbCydyL4zS556/qgQj4dM/W0Y9IaIQUEEHQIBq0+iDKL5rKrUmIhfqxOEXleoR+cZ
         X5EVYS21qypUlIH9nCUgQcvFJSZRbDwJchYu4WCQJhC6xdSroCTGB/for/+bD5pNpNJg
         xZpaqHAVVUmkNeVx4f1BSmCc68k/OoLAn6LEpukHF26FjKOXz57pQQP6VyXZKlk0DXpg
         xg9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798573378; x=1799178178;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k3bOsYPdKci1t+n0bsmD0I/H7T2UOPmmouHd7Kfq3m0=;
        b=WJpekFmqbewcelUJszAg3TMeFAPEN0KJdEbcdBgHuKBaqmyhv8aEoUTSFCp1xZxjaa
         FB/Bc4FTipmbC1B9+Y7ZSsxR9oKlePsszKV93WKm5S6tqwFZTkhLemfROIzStth66qXW
         Q4wqcw/HrEGUf/off7DjCaGvIWkOUwdGzTEiTnmPmwY63erCSEtv9Y6BlJ5ImrXyXUVN
         wvUYSm3XZWC6C1g1WJ8b1Ydsp59cBSnqJqxr8/hy+Uv696rHf+92GONuY7QxBaPdCqa4
         cnDclMfh5dDvukuSTJlI77qqq6swYlUeL19/l5eiv231kj6tfkjIxdVTdYSk/x8WE0DG
         nogQ==
X-Forwarded-Encrypted: i=1; AL+hErE2ppP9YHTUoU+Wjmr7igXm8xopPOrZW6B5TUulpUfVWOdeFlOFQxXHlNb+iecLTsDE3YjqDlhL7Yeq9NCZ@lists.infradead.org
X-Gm-Message-State: AB4q+uHAGqhClQDSNJ2HywpnPDonvLl5ANd8Kio4WsgWieb6aUE5IJhN
	zFbumogwJsKseBxDnH77tWNTgefganfj/BSpnTlVjmWc/Il9MtRjlUvG
X-Gm-Gg: AZFdTZd6oOf1qk6LRZ0xc4aN/x1VYX8twqzQR5bnW0OVsdwwDlqX12y7Gj0nfmcdx65
	BLCPsWUd44Y3qxmfYk55OUDvunbaOW5FVUpPoHU0fX8PVC8xbfxH7y/N93Wa6XgOmDkX/5OnXmB
	/89MVF9xiKn5Iz+UWDSLyWOnKaRWCOeA41lH7UPQvwAZyntjRpYmJHn1aWw/Xq1UzJi6RP7eWCn
	+h7vUOmrPh9g+zHDiFYjxE7GwVtmFtGwWiWD887nK8Rjncum6yiLfi0ekSKgbVsqba6QY2KJkkc
	sD1k1eCj7pQjYpakeRW/z9AShTKNBiFotREzGhyIGsybVRXCTF+gzK7/Ms0huDDe7n9W6c9nBoS
	Zj4EgehCErzEaBAJAes2TFNS1nttj3l/4/sF1Vv2DJWz3AHaf+QqLEgthFjV1MqdHrjizfE8nJx
	FRdwup0HgUqq/qZhTHgA1i72m7ALqXkkrEevQWuhK2s1nZ4PJpEdwIJhBzAtmfVFfLA+g31+P2l
	VgPu3o4Ey3P/IfotvF+1p+2botnWWfj0iQwbeZQ9rSTCb/dyZgzrX5TiXcsdRrk7Aeo4VJaXJDp
	zs4+R3G+YSal2oU0gQdg50yMF8eFEvmheFDh7c00S+5t+b9yS9rSTXB/11ph1pkg2ocXV4Pr7rN
	TAWUSVUldJFbt
X-Received: by 2002:a05:600c:3509:b0:4bf:3937:a92 with SMTP id 5b1f17b1804b1-4bf39370bc8mr97204605e9.9.1798573377995;
        Tue, 29 Dec 2026 11:42:57 -0800 (PST)
Received: from localhost.localdomain ([79.117.198.103])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef09175d3asm70082560f8f.40.2026.12.29.11.42.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 11:42:57 -0800 (PST)
From: Jose Nieto <jnieto.alaber@gmail.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-amlogic@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jose Nieto <jnieto.alaber@gmail.com>
Subject: [PATCH] arm64: dts: amlogic: khadas-vim3: mark the Ethernet PHY as a wakeup source
Date: Tue, 29 Dec 2026 20:42:49 +0100
Message-ID: <20261229194249.270488-1-jnieto.alaber@gmail.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_114300_682045_8042F2FB 
X-CRM114-Status: GOOD (  10.11  )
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The Khadas VIM3 uses a Realtek RTL8211F Ethernet PHY whose interrupt is
routed to GPIOZ_14.  Mark the PHY as a wakeup source so it can wake the
system from suspend-to-idle on a Wake-on-LAN magic packet, matching other
Amlogic boards (e.g. Odroid-N2, Odroid-HC4).

Deep suspend (mem) still hangs on resume on this board.  That is a
separate VIM3 issue, also present with the vendor 6.18.44 kernel, so WoL
was validated with s2idle (freeze).

Tested on a Khadas VIM3 (G12B): with the PHY interrupt registered as a
wakeup source the board resumes from s2idle on a magic packet (uptime
continues and SSH comes back); without it the packet does not wake the
board.

Signed-off-by: Jose Nieto <jnieto.alaber@gmail.com>
---
 arch/arm64/boot/dts/amlogic/meson-khadas-vim3.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/boot/dts/amlogic/meson-khadas-vim3.dtsi b/arch/arm64/boot/dts/amlogic/meson-khadas-vim3.dtsi
index 73aa6b5a5de7..86c2a2e88ced 100644
--- a/arch/arm64/boot/dts/amlogic/meson-khadas-vim3.dtsi
+++ b/arch/arm64/boot/dts/amlogic/meson-khadas-vim3.dtsi
@@ -298,6 +298,7 @@ external_phy: ethernet-phy@0 {
 		interrupt-parent = <&gpio_intc>;
 		/* MAC_INTR on GPIOZ_14 */
 		interrupts = <26 IRQ_TYPE_LEVEL_LOW>;
+		wakeup-source;
 	};
 };
 
-- 
2.47.3


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
