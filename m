Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22689606A320
	for <linux-amlogic@archiver.kernel.org>; Mon, 30 Nov 2026 17:58:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tyuaPtJn;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KERg6D/w
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:MIME-Version:Subject:
	Date:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=yxrFHxe4fw2GLCKazDepXg1iaKAQV1qRJK14j2s1Kz4=; b=tyuaPtJnES0GYxfazV+ip9wwKj
	g6N2+ctlWaKfddfQxxWIy/mqIou+Qid1rHqvcB7CloWqah94/cXNhOx6Qvek3rUP34NSNGmS6tdnK
	TR47Gai8+Rgqy22rv4ldHRfrYhNRQC0dplhju0K7Nr72ucnQOwX3CTPjvkQIJjAIt8ZOD5sWMj8le
	wb0eeNg+sKM2pD5IzQ6cMbtbL+J6VYF+VxyDk3/nqXfdaPdBcATXb3T55wVLU5pmi0xOlX1XHNAki
	VUpLUfXsWvMBEpKLbGNL0YF1a+wbGOMcgyifPSZyxc382At/KtgA8NK6Vv4ua8BvSgPxh80rBsYWH
	A6P5Oonw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY5eK-00000005XcC-3tPV;
	Mon, 30 Nov 2026 17:58:48 +0000
Received: from mail-wm1-x330.google.com ([2a00:1450:4864:20::330])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY5eI-00000005XbA-0yQI
	for linux-amlogic@lists.infradead.org;
	Mon, 30 Nov 2026 17:58:47 +0000
Received: by mail-wm1-x330.google.com with SMTP id 5b1f17b1804b1-4bb70074ab2so114679705e9.0
        for <linux-amlogic@lists.infradead.org>; Mon, 30 Nov 2026 09:58:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796061524; x=1796666324; darn=lists.infradead.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=vY8/nikKH/AeNhdfA+E7fHTxDkoPONrzgcrfp5Am/Do=;
        b=KERg6D/whNKfah2IVB29AHQyMYL8Q1NbgGfP4wwg+nbAQSv7DwyBKGVMGm4kPZnBvV
         NeZYttJInBqIhxaklYBvnQAVfInz9OrwFztf61feUt2ckETasZdUjmORmJXOmCEbWfQY
         MP3syLtOxUZ46Kee6wUWaRlFrDMvbVSMpa1U43pHzqHy00ovXnUgV8IosUSaZNooph/c
         fUH0w/yGbbAjVxTA5853YxZMg3FJDPXsLDp+PcpWebH5XuPbd0uxwQvYZjP9Kr0qph4E
         V8ezik2BcSJBNo+DdZkWClFh83q+URS1NpyBliyvozVBZZK6q/9zBacYleqSCXzXSPjI
         aphw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796061524; x=1796666324;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=vY8/nikKH/AeNhdfA+E7fHTxDkoPONrzgcrfp5Am/Do=;
        b=0W9idlTJ2MTJbgwgTZTjop7UNqniCBXodm4NH3kBSolAGuIeV85oZYNDaf+muuvwaa
         d7BftBZP1KT4ydV3ywqy7QIjxRHFB7/1UE/hpCNRhsUqLrJc0P4AinPsBHV9ZXLg/Eis
         NowkPaO3TBfmcYiGNZHCme7C7Gz5f+3e1ek/gzL4lbT2NLUr81k4YSOgV6fWGLtdPLdz
         0gyaswRsCnx3DxiXTKBCe3+qw089pohJoltA1mvG7qG9aFHK2E6IRMMM9nwgkMbirnos
         xRWPluxnN4/5586qcPhoTxNMdveo9hJBrmgsERD0yqk2IGt49Kfq1vMPhc9Xwl5gRlPe
         tWXQ==
X-Forwarded-Encrypted: i=1; AL+hErGr4XLyy093kF50gHd7lrkFzLmSaK8Vov/Ig5Co5K/BLNMpCF8UmDWZOPwIUeWTzJn8kmtOe2c/+Jczmgco@lists.infradead.org
X-Gm-Message-State: APuU4Z/05r9/3rEUqkoPdZbvNua1mvjKuJ/T570oIthxbPw98J5yBNEq
	YUcuN77uIb5yZBSH3MWq+/pqU9CUrAeLhH/g7/R3o3ljAN74QcZpRgQ2
X-Gm-Gg: AZFdTZcbi89ot3tDlW60PCbotxlwXkH3Uak7bTqHQZHH7kPZyv7E1GM//8W6yjW0rd5
	iW7s01Fi+DGdLXfR3xRCiBcSJMDDrRqe5B3/gFc5SKyPAeVz/cvdofAnJPxlw8Wa9pAXgQKekX+
	3V+MnsJ5iqGwUtRBx3W6K3c70oUcnSfaVil5xErYf0rxgIOtIRSvNoTvVbrc5MhW7EADCRagMJY
	vvlZ2wIZVgQHmGZ/dIH1NU3+eOQeiTM3cq9pOlJimfR7xu572/Xd+Y7NJkUVsdTriNXoht1NPD/
	plbz355VBEAUoyiWKw8XY3fyOS9TUb5zKCEIISL0HlOWZMyD58xs9rI3BsDi/sQeT1hoTqpArLN
	EZha2YrNlZGeueaxFVrHQwiX5d/lAL220tlhHtEFl8+8Oid+2+W3FaaLwt43AktdVEr2sHVS/mP
	KSU1+1UkNvEfuLkkMcqiQ6KKBCrLbHLb+sklF7pjFwrQqgd7O486dna3fCqD7sc25TLeSmR+A6q
	uGZJlI5ReUjqF9wiRhv23jFF2HU3qIRwe2zy9BOUQaaHfHB2+PtaUaE4Opp+hxpsGfLcFyS+hH2
	EeLnVQ/1lZTgfgQlsLyOmvA3e23/OP/+LK4VNOEX2HdVDR3gzg43QM+eqw==
X-Received: by 2002:a05:600c:4e0d:b0:4a5:e6fd:65e5 with SMTP id 5b1f17b1804b1-4bb88922a67mr655385715e9.31.1796061523873;
        Mon, 30 Nov 2026 09:58:43 -0800 (PST)
Received: from [192.168.0.253] (5403F394.catv.pool.telekom.hu. [84.3.243.148])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bb906817ccsm600614795e9.5.2026.11.30.09.58.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 09:58:43 -0800 (PST)
From: Gabor Juhos <j4g8y7@gmail.com>
Date: Mon, 30 Nov 2026 18:58:36 +0100
Subject: [PATCH] spi: amlogic: spifc-a4: fix typo in a constant name
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261130-amlogic-spifc-a4-fix-typo-v1-1-4b869f6e68e0@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x2MQQqAIBAAvxJ7bmFNKegr0UFsq4VK0Ygi/HvSc
 RhmXkgchRP01QuRL0nijwKqrsCt9lgYZSoMDTWtUprQ7ptfxGEKMju0Bme58XyCR21YU+dIGbJ
 Q+hC5uP89jDl/e871r2sAAAA=
X-Change-ID: 20261130-amlogic-spifc-a4-fix-typo-34e307c0140a
To: Mark Brown <broonie@kernel.org>, Liang Yang <liang.yang@amlogic.com>, 
 Feng Chen <feng.chen@amlogic.com>, Xianwei Zhao <xianwei.zhao@amlogic.com>
Cc: linux-spi@vger.kernel.org, linux-amlogic@lists.infradead.org, 
 Gabor Juhos <j4g8y7@gmail.com>
X-Mailer: b4 0.14.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_095846_287680_99019CCD 
X-CRM114-Status: GOOD (  10.83  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-9.8 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	UNWANTED_LANGUAGE_BODY,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Rename the SFC_XFER_MDOE_MASK constant to SFC_XFER_MODE_MASK.

Signed-off-by: Gabor Juhos <j4g8y7@gmail.com>
---
 drivers/spi/spi-amlogic-spifc-a4.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/spi/spi-amlogic-spifc-a4.c b/drivers/spi/spi-amlogic-spifc-a4.c
index 16346f50c7d9..e44c7dc4575b 100644
--- a/drivers/spi/spi-amlogic-spifc-a4.c
+++ b/drivers/spi/spi-amlogic-spifc-a4.c
@@ -135,7 +135,7 @@
 #define SFC_DATA_OOB			BIT(4)
 #define SFC_AUTO_OOB			BIT(5)
 #define SFC_RAW_RW			BIT(6)
-#define SFC_XFER_MDOE_MASK		GENMASK(6, 2)
+#define SFC_XFER_MODE_MASK		GENMASK(6, 2)
 
 #define SFC_DATABUF_SIZE		8192
 #define SFC_INFOBUF_SIZE		256
@@ -1019,7 +1019,7 @@ static int aml_sfc_ecc_prepare_io_req(struct nand_device *nand,
 	struct aml_sfc *sfc = nand_to_aml_sfc(nand);
 	struct spinand_device *spinand = nand_to_spinand(nand);
 
-	sfc->flags &= ~SFC_XFER_MDOE_MASK;
+	sfc->flags &= ~SFC_XFER_MODE_MASK;
 
 	if (req->datalen && !req->ooblen)
 		sfc->flags |= SFC_DATA_ONLY;

---
base-commit: 5bbcf53fbf6e9928c840d87baafff682ad76040a
change-id: 20261130-amlogic-spifc-a4-fix-typo-34e307c0140a

Best regards,
-- 
Gabor Juhos <j4g8y7@gmail.com>


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
