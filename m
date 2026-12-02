Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D66CB606A6AE
	for <linux-amlogic@archiver.kernel.org>; Wed,  2 Dec 2026 10:08:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HhB27t3n;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=AiPmxz59;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jBgSEjs6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=c8UOPSD5h416G8zfgj0w+xlij/TNxbwVz1bHs4BUmFU=; b=HhB27t3nhBLwUIKQZOtA//BDKG
	cO7c4kktT4XEBf5kaAjzD0yJyn0eiE9CpTVT7mYt1LiwiqoIr12881dieb0N5GQQKy0oWhCZReCly
	LZet11cZpaTIJNIpe2IhHYqSjnSk2Nl2Mk6g2PsSUsiKF3ChIYX5JTY/sxb5j8rOrcP50atdznaCs
	tdGb2SxllXlFJh33Tnehs+W34q8nKPkGEj9ZU9Z94xOrG4lYo1aYadSWOFjfYo8X2Sdh9t2f3Qhtu
	TobcWIY1E610bseM6POw6CvV/EWjCEh3IKO83jBwZ9DYW+YcR2pzjpnEy4qZ5axxqyti2WCofNAnw
	iGAAycRw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhFs-0000000B1bc-0CcG;
	Wed, 02 Dec 2026 10:08:04 +0000
Received: from casper.infradead.org ([2001:8b0:10b:1236::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhFm-0000000B1P8-3deA
	for linux-amlogic@bombadil.infradead.org;
	Wed, 02 Dec 2026 10:07:58 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=stnQY5+oTTQf5/BI8TZe3V0BquXUHHmSwEugrMYRy80=; b=AiPmxz59/uwLXEzmufFgoTOy0M
	xMSs4OGSNujua0T6FNkJ+4UqouRmZPLsXv4QCRwQD+XFt7t81bdFKoTTqzYFoxuQnSMwQBAvvxCa5
	jFl9xmGsyAcn85Z4bD1En+9QXPC4g/wbx1JjfMZ85fV/Y/bvVNAnJ1FKdwyW72aouVmUuJJfDN99E
	CftHi2UuGbsOr7F4GLvYmwEtrIeo1fhv80T95ED/KUuOI7wJPxsN6mjZmxdnQ0mE92KFrBT0tAdUB
	wHCKAWRMF223TumrSSWL4P2c4oTso903uQxdeS7PFCv8ZjRDXyU++AbbuwcoZMPnPfSv6UDdCZd7Z
	OOXDm8zQ==;
Received: from mail-wr1-x436.google.com ([2a00:1450:4864:20::436])
	by casper.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhFi-00000006Sjr-2eln
	for linux-amlogic@lists.infradead.org;
	Wed, 02 Dec 2026 10:07:57 +0000
Received: by mail-wr1-x436.google.com with SMTP id ffacd0b85a97d-4a32576da88so7431496f8f.3
        for <linux-amlogic@lists.infradead.org>; Wed, 02 Dec 2026 02:07:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796206073; x=1796810873; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=stnQY5+oTTQf5/BI8TZe3V0BquXUHHmSwEugrMYRy80=;
        b=jBgSEjs6j/Ti0Hc8FMCxv6+Q75/h+OuUpDNPDJbcO+3eTANTTVOB9r7s+nxSX3m32W
         7lxKsXI1nUK/gnXTrg3fYQ18/Sv6/QMUf7L+Z/UWAv+rK9GPNkngikN1SwCsiAiBn8wa
         OJnOfmKD4ltbbh7PEXxBxTq99Ht5n5nuBzX1KThcD8IHZIo5LsTNigh5nXCKpXwYJ+yE
         696IoX7vU2/Ou3UowqG4dDcGKIlnLASnnBfWiUwY+hgbdJoEcroGkpCKeW/HIQT9iLec
         1kvt2ivNsDCKgcvozNZfTblNHqUAYnUH7KDtj95bP8brov/dZpV+Zl/+xiNnRnn7s045
         0YDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206073; x=1796810873;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=stnQY5+oTTQf5/BI8TZe3V0BquXUHHmSwEugrMYRy80=;
        b=GdUYpnY9cROZnB2wRc90y9jLJlL5ubnryD01+oZSlkcm1NNPjqn5pe3wui5pgZL2/l
         N8vc+FcYqDMuCjJTXux7KtDqwlKKCVXuzbVuXtmKtT94SqBCgDZ3xNJxTs16xoVaRZVd
         mjJRQz4t12WHvGjoJ5cRFykc6SIGQfmkzG93CNTaStytpXA4OA2CWHRYs+h9W0wEeyhO
         /D45C8hUw95C3wvdHZetQs/TDu+bwaXO9pDOnhJvTeaYXFFhMA7WJ8VrQ8Nibm85rUlx
         3mui6wN2QwyFqFwpiAqJ3JuMTZObOQhB1gSJyazhyqqngahJPBlUnO2shv3LPB/Vq7cn
         qTvA==
X-Forwarded-Encrypted: i=1; AL+hErHSVI9gqlDE4/KwvZKmL2ZaLKDRBQ52yr4m0yxQx5ChrM+1jDhznaDLMVevOMfsgoBXJqOG3kQ3221KBZc9@lists.infradead.org
X-Gm-Message-State: APuU4Z9snNRQ/SRcGRy8Wbg5dwmIsA4BrisH1J2OGDLR2csSgaR+3kWe
	YITNtPVhq4y0wXPKFmhLz+kRzojc6uqh4zqM3au00MFrcLf3LbXBbNJX
X-Gm-Gg: AZFdTZceeRUeSRZ/pm0PKjtYS5PKaPJogN3efndUE3/RQpxghvdFfzQdXW8h4qFMaF3
	vmA+g/dQf6mWA3JHcAMa+IAMmdzpsGcYSURlRgVv/ZiYwgYCCR0T7y/siBC6vYTXa0ziYNWBwb1
	IdnyEbTbztLPdC2FyPd+V0BPaI4ero6RgG8OMeBe9wTzdU98Oi6KPw1s9uivXQ2+wzZDqszFx5S
	Oea23rRc0xh+VdXQg3TehBDBVT70jrB1VN4oFK9Qh5ZWq0qd09RqxF3DzsRBEYH9p005Tu4aJuu
	8fgyJG3JptK+v5bEcq6MfxKdk/m51ErNlC5qbXGVaykDHq90n6JNSvd1DhERC9EojhfSMTMwF4K
	ql9QTxqYnD1fDse/HLTy0GBgLPFgv2+jvjFf33+pMcl+5qM3/DjfdhPl9H27UzRmln14Ug0pGPA
	GHJHOPpmwo9jwmj0uBRMxI+gTgXlMgnbS5LOcrLzSpdtIRCXxyKZvKEzISPij/SGqyUTxQH9f9/
	w6tNx4ko5eGsJUQnOrLbmIi9ez27d96rt6C0Yh8UZkIxlX/Ndxl0+4HA0qIErYaANzIx0AmRdnC
	CbIswH0sVHWVpH5An5krm53d+rPtJQNWwj5jFvenrmpksQ==
X-Received: by 2002:a05:6000:2383:b0:4a8:8004:5261 with SMTP id ffacd0b85a97d-4abb6d04250mr90832306f8f.44.1796206073197;
        Wed, 02 Dec 2026 02:07:53 -0800 (PST)
Received: from localhost.localdomain ([79.117.198.103])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a67fe75sm87617495f8f.24.2026.12.02.02.07.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:07:52 -0800 (PST)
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
	Alexey Romanov <romanov.alexey2000@gmail.com>,
	Jose Nieto <jnieto.alaber@gmail.com>
Subject: [PATCH v15 16/35] crypto: amlogic - Add support for AXG-series
Date: Wed,  2 Dec 2026 11:06:55 +0100
Message-ID: <20261202100714.115460-17-jnieto.alaber@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261202100714.115460-1-jnieto.alaber@gmail.com>
References: <20261202100714.115460-1-jnieto.alaber@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_100754_892654_2B2F8EFD 
X-CRM114-Status: UNSURE (   9.93  )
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

Tested via tcrypt module and with custom tests.

Signed-off-by: Alexey Romanov <romanov.alexey2000@gmail.com>
Signed-off-by: Jose Nieto <jnieto.alaber@gmail.com>
---
 drivers/crypto/amlogic/amlogic-gxl-core.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/drivers/crypto/amlogic/amlogic-gxl-core.c b/drivers/crypto/amlogic/amlogic-gxl-core.c
index 0fb0da20e06b..08d89db14788 100644
--- a/drivers/crypto/amlogic/amlogic-gxl-core.c
+++ b/drivers/crypto/amlogic/amlogic-gxl-core.c
@@ -290,6 +290,14 @@ static const struct meson_pdata meson_g12a_pdata = {
 	.support_192bit_key = false,
 };
 
+static const struct meson_pdata meson_axg_pdata = {
+	.descs_reg = 0x0,
+	.status_reg = 0x8,
+	.setup_desc_cnt = 3,
+	.hasher_supported = true,
+	.support_192bit_key = true,
+};
+
 static const struct of_device_id meson_crypto_of_match_table[] = {
 	{
 		.compatible = "amlogic,gxl-crypto",
@@ -299,6 +307,10 @@ static const struct of_device_id meson_crypto_of_match_table[] = {
 		.compatible = "amlogic,g12a-crypto",
 		.data = &meson_g12a_pdata,
 	},
+	{
+		.compatible = "amlogic,axg-crypto",
+		.data = &meson_axg_pdata,
+	},
 	{},
 };
 MODULE_DEVICE_TABLE(of, meson_crypto_of_match_table);
-- 
2.47.3


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
