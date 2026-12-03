Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BE80606A322
	for <linux-amlogic@archiver.kernel.org>; Thu,  3 Dec 2026 21:46:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tsRbNWew;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=S0zb2NDh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:MIME-Version:Subject:
	Date:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Gu6XZJEusteoDqEBhoOK2VH670Qfcx0fs3PW683bwzI=; b=tsRbNWewjKgLNo7HR5aqjKvO2L
	E33K19kFlAsxwMx5TA/DEVfji/JU2QP8qC0y6NDss6FGP5Z2CQ1sjWPQbz+hSgZF2hPcE5+1IAjfW
	rELGq+sE9imA1/027+pS5ssDVILInO6MbGA2gRoJYU7PBNN3/YoFf2fGIWBJ3AiECpQD+3EUn2GVj
	ubFQC0DBFzdgk2oeF+alLShkyEw0yFY2rrSDj9mJFOgVTWLhR1xFhD50a9MEiprKRxf91Hf0EoIcU
	k1lnmHJnYt71gg5DOxJyrYLqL7TPrmX00DKvZbBlUApeuFpsEl+YdzpOXDFeGjl1wzISrJkM+INLf
	Y6DGoCfQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZEdd-0000000G1uP-44kx;
	Thu, 03 Dec 2026 21:46:50 +0000
Received: from mail-wr1-x42f.google.com ([2a00:1450:4864:20::42f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZEdZ-0000000G1tT-230h
	for linux-amlogic@lists.infradead.org;
	Thu, 03 Dec 2026 21:46:47 +0000
Received: by mail-wr1-x42f.google.com with SMTP id ffacd0b85a97d-4a7b8abe209so215333f8f.0
        for <linux-amlogic@lists.infradead.org>; Thu, 03 Dec 2026 13:46:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796334403; x=1796939203; darn=lists.infradead.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=j7Ydy9cmunnMxEBo5sKRH8Vl6FgpDZnWJ7RWB6Et0Ks=;
        b=S0zb2NDhZyk02wFjVF7b/a1sUpkdBxnnyt7fqZ75n/3KhqLCUe4GowC1wTi4a+ZlG4
         BHcZ1JcPKX4Q/uKWhgY/6gqRZnv5dGL/7Hj7YyTeQ53MyDPCMJec4VF91i++iIiodckr
         nfYaozv1rf+Kj7V/QBAsAZRULe157y+x0m2W2WuqbURjbFD5eVvtapllgoMceW/a7LF9
         S/WuLeGoxpmgtHuiVQUGPKebzNIQsliOqUAFoeyQTR9NnKQVhjuJl+JKk1khIBuxVkcf
         3ZAIPLL6VTuxaWR4aUidgGngH6CshR+GzVz9K/zoAN7uLFenKu8yLYrE/ajsRcB0gK5K
         52Aw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796334403; x=1796939203;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=j7Ydy9cmunnMxEBo5sKRH8Vl6FgpDZnWJ7RWB6Et0Ks=;
        b=K4G+LzSLUM9nGBP4CFKL9iQz4V19XIv4Op8nk6dKHm3iRGvVfELNTg4+w7IY9GKEia
         ycRDG2zSvadLdUMxo6d6saFtvbo+q+C3HnLCXEq+QGMTs3Ehjcdt/wK3H2ptoe9gBZVX
         kC8smHj6y/fvg0x0YKfr5caMir7h2nGp4dMz9Ogtr7I/L1orkma8NxRU90+XWe05+JNc
         XZ6iZ6ox1qDy4qEb/7CmXkgUvnxhL3xUXRR+Bnv8t1RkhXVq3Yx2s1oG+ZoM88kZ3ecF
         xM2sWUYcu/3cPOlC2QwA7/jM6RFBU6XMnQduGgRUGBOJ4alebKML5e3XmZzF09qvIwXT
         kPtQ==
X-Forwarded-Encrypted: i=1; AL+hErGLI8jU5NFb6Xd2XvCpoEK07ebNiXKB1O4SQuv2Je1a3HOuJ21vRov5ZLmB9faTe9VfUUCBO6LJWHw7xKG+@lists.infradead.org
X-Gm-Message-State: APuU4Z+VgIGAFKyG2Vm5RPLZ5IlO9ESIm7iK/U7+FZKLtW15dgUTTkkR
	zGwzUIuhQ/zgIpsXBAWVbzOEbYQrbkon/RtReKDuptr/GdS9x3GVdifUGFM7SnNsXYL5BKW1IiS
	xV53PfIA=
X-Gm-Gg: AZFdTZeczQFN5eMxmsWuvBydw2pP+EdJEca+RnoujpRe6FmOQBoc3yE0mhTMNceGXzL
	zWNU2YC/KhjT4+wPwEVZfiH/R/1MKyqJOjo8uJkl2IoGcVQFR5VJFv+BRji4PSF3aNIJYQmcWDC
	douH4cw1qfk5sIiRf6FS9vdPx0UrvmCTMjMm+XP17u8/9NUx7Num/w87f82rXuUVlz1uxHHAeE9
	xIMRi8Ri4Zn+I80YqR5af8bqFJC8GPcFeox+Ey9TKzsRcejZfNgrnndN3xojNs3NtcTQO5nu3I3
	XoUOF0cgfQAAl2uWCRcCIWhHmq0ywTBXYDaE7CqM7Z/h2F2x/NGtTRGV5Qwy/xKny5D2DeXcdFy
	Ykpm/LLc4enk3Pe2kFZeCCGoqjlKtMlcJwJHqRIcL2YwYl0zwfPIyBrCGNqBVecYsGBodU1XtbL
	TQFd+NxKnLFt7aMtnX8OW3hmuBhTY0Ac75nQJm/7H+eXyRI2g3d4SE+8/mi5EvN6DHY8HDK9d1S
	FvzV8sqh3DnCDcG36eqsDRXmJzgiCwXPVJOpGL9Dm1/+4ARnqHB6pFZy0VwKfdqTbcJGwQNPFQY
	IrNAQ4vS0/XeUC/9KVW+w3xY4Mk5OY1N/PHDQg==
X-Received: by 2002:a05:6000:2889:b0:493:8c32:94 with SMTP id ffacd0b85a97d-4d1e9c15799mr260997f8f.38.1796334403116;
        Thu, 03 Dec 2026 13:46:43 -0800 (PST)
Received: from [192.168.1.123] ([2001:8a0:d6cd:9000:86f4:4e71:9fc8:3183])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ace05sm1739739f8f.12.2026.12.03.13.46.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 13:46:42 -0800 (PST)
From: Daniel Drake <ddrake@baylibre.com>
Date: Thu, 03 Dec 2026 21:46:17 +0000
Subject: [PATCH] pmdomain: amlogic: meson-ee-pwrc: Power up all SM1 NNA
 memory
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261203-vim3l-npu-pmdomain-v1-1-a84e7b2c567e@baylibre.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3MQQqDMBAF0KsMf+2AidCQXEW6UDNtB0wMCRVBv
 LvgO8A70aSqNAQ6UWXXpltGINMRlt+Uv8IaEQi2ty9j+4F3TcPKufy5pLilSTPHaJ1475w3Mzp
 CqfLR40nH93XddIQooGQAAAA=
X-Change-ID: 20261203-vim3l-npu-pmdomain-dd27e997791b
To: Ulf Hansson <ulfh@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: linux-pm@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-amlogic@lists.infradead.org, Daniel Drake <ddrake@baylibre.com>
X-Mailer: b4 0.14.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_134645_554236_BD5C91E2 
X-CRM114-Status: GOOD (  10.55  )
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
X-Spam-Status: No, score=-21.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With only the lower 8 bits of the HHI_NANOQ_MEM_PD registers being used
to control NPU SRAM power, most of the SRAM was left powered down, and
jobs on the NPU would never complete.

Assign all 32 bits here, matching the khadas-vims-5.15.y vendor kernel,
and also matching G12A since commit b131329b9bfb ("pmdomain: amlogic:
Fix mask for the second NNA mem PD domain"). NPU jobs on the Khadas
VIM3L can now run to completion.

Link: https://github.com/khadas/linux/commit/26880f8932f5a03fce5481ddda29b2ec7ef45c1d
Signed-off-by: Daniel Drake <ddrake@baylibre.com>
---
 drivers/pmdomain/amlogic/meson-ee-pwrc.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/pmdomain/amlogic/meson-ee-pwrc.c b/drivers/pmdomain/amlogic/meson-ee-pwrc.c
index 338f70d77bf0..7560603cab4c 100644
--- a/drivers/pmdomain/amlogic/meson-ee-pwrc.c
+++ b/drivers/pmdomain/amlogic/meson-ee-pwrc.c
@@ -199,8 +199,8 @@ static const struct meson_ee_pwrc_mem_domain sm1_pwrc_mem_vpu[] = {
 };
 
 static const struct meson_ee_pwrc_mem_domain sm1_pwrc_mem_nna[] = {
-	{ HHI_NANOQ_MEM_PD_REG0, 0xff },
-	{ HHI_NANOQ_MEM_PD_REG1, 0xff },
+	{ HHI_NANOQ_MEM_PD_REG0, GENMASK(31, 0) },
+	{ HHI_NANOQ_MEM_PD_REG1, GENMASK(31, 0) },
 };
 
 static const struct meson_ee_pwrc_mem_domain sm1_pwrc_mem_usb[] = {

---
base-commit: 8d7fe9885c62fc9a95bf55d9db244d9672a8aadc
change-id: 20261203-vim3l-npu-pmdomain-dd27e997791b

Best regards,
-- 
Daniel Drake <ddrake@baylibre.com>


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
