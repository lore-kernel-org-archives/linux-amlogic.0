Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1088606A31F
	for <linux-amlogic@archiver.kernel.org>; Mon, 28 Dec 2026 17:14:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RRhrvPeu;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rzFwwLzF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:To:From:Reply-To:Cc:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=E7JLwV3hmtNoCEqqCqFJzAz/fv8cSO9+MXtw9PkQ7vg=; b=RRhrvPeuScOuqI8NjqoWhaWrXF
	ur2spMuapclwUjGwcH91OPIzaJ+3X/3pOKrErUW/UgUI8ujJEv2HLQpWyCzdq302qYVRW/XoVVO/I
	j7EwGuNb/tWp8CqmUWQs1BNyI6dXdqXNtjVaxLfjz2gPDAFy5ZAWDhQ17IwDFJcZNXwxLHBY95Kl1
	kZYPOp+4n4fkEgtWSACaa6BXnZjkzURAjzpdooOpqC6ZM4RLEqXoLXvS2Ux7lxgKdOaxDGCtDZ3JY
	bZAhdL6zzThMP4BGU98/9eBnegjiTKMSRVbtJGSl6Fov0HKhGt4RJCHPdQ/rjxCx1Gco7iGD2m+lJ
	gfF43TQw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiEIU-00000002cOn-21Tm;
	Mon, 28 Dec 2026 17:14:10 +0000
Received: from mail-wr1-x42e.google.com ([2a00:1450:4864:20::42e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiEIR-00000002cNp-2P7P
	for linux-amlogic@lists.infradead.org;
	Mon, 28 Dec 2026 17:14:08 +0000
Received: by mail-wr1-x42e.google.com with SMTP id ffacd0b85a97d-4efb90d8790so3512724f8f.0
        for <linux-amlogic@lists.infradead.org>; Mon, 28 Dec 2026 09:14:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798478046; x=1799082846; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iyHD3JnKf36vmwISV7BqsPzRFqEHzYQxKrPbrScDvlo=;
        b=rzFwwLzF96ECYKjXEaufMwbYZdv9L0aDQDMPLulPU4Xjgdr1KMRhNNCact+eKyuqZ2
         a8IHpR2g4YOIFOpcwHyzKbA1OM6D+bFMYknq2/ZMkdiOkZFIqguwPhgHkwNTqHeWFg6V
         rz17fxgd9xxlXrmuMx5a81iPdn/TPSV7ZaTgqzR0kNbGL96m6+UA9XmcIUor12iowEGT
         1MnDR93828sbbJs+P67lcAztWPf34mwYPhCcg0jeCITZtzPsB/RPqXWVS3kwAh+qawwX
         ABqp0MEFVkSoRyzH+0Ff4w7+KdTD6iUS6TJuBltH0j1UZYBwBWD9MjVIpupo8CpLnSKU
         Zjeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798478046; x=1799082846;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iyHD3JnKf36vmwISV7BqsPzRFqEHzYQxKrPbrScDvlo=;
        b=QRA9CvH1vtHSdkh5xLRs6PBYfQsoIN/3LVuzd4Ei/8vP99xcVzzIFBu9vi81T+eiFS
         tlFsY2weh6TYiqojwPTFi/JR5nfxZL8OU6V5Wk7dgHZvAgH7Nsoyk5VLsseMBNO9a2B/
         r/ZLTUDVp9oGkn1Y586yM7czVSBhy/U82Lxu4YvVoD8GLf0dHP/+axJkwU3IfCzLZS80
         8NZ8nzTT5sFEknc03hl8TGX+828xKjWiOEoJ0AboiqgCFBSgtUTj8B+Xa+IiYR17Tbvi
         tzcm5W3SKkbdo3Je6dqSs2PnOHcU9IneuTPeIYGFXKM7UAjDJzb4qBCLfE6904xZKDe5
         djQw==
X-Gm-Message-State: AB4q+uG+DklazK8LolEbG5uy/4u2/yjUDTnCcNb4QndGfTQc+ZnOEotI
	278KrdzVWvEoD75t8yrfmn9aw1SlEMOJsK0m0RpsQtDY0Fn6+hfnLHruo1jYt0zz
X-Gm-Gg: AZFdTZcYinaZgY+MMFgxDN6vsYOTsO8H0XCne6MuoiaXU1vAWg2S4DFR16RpNhBdIeM
	0Xb1aFHb8iJwRFWsBr7aUE2RB5A/RGV+8SPpStqoxVi263nJIKAhKC4+jhxQLWrkrjZCP6z0+vD
	/S9dMr5WQfcsU7PjSr5cbvyS8vGyP4la8W56oU4fSHFk80iAS31kJet56ZC5cFjbw99wBUCqEXR
	nD+JYMfDEvzkklpX/PPhb9y2P5VmJ09PO/L7Jlvh2cck4c1keyVfecoV670WhBIzTnIUyXFJVNH
	HnX7kx7GafbYmG2XPyeKWumBTBv5/kgF04bv3I9GRLOf/kSP0v9/GpUgraEjGNDLNekpHsnnmsM
	vfb7dNMv+PVPjjUy0saNTih6wDu2eb9l1FcHDI5CoYlXHM62pZvzjY+lMMlZcqoAOMrx4w30RsZ
	zd06/JN5afcGQZ7uROszwo0tv0rXoMfweD+uulcUK9UclmpTrxoUUj5MojBO1+Bm6IYGUfRBMdU
	ywlo0fLxr3I4XeT8DaR3mej0Iu32AMaynwd4+mjSpZ6rgcC4ymZyITuPrOb8xz3HKq4pNUC+xQ1
	uQtl96SGeQWWqFotbH19W68Nd65dgX3bjLdAVoFUYQ+LBzY9t9Aq
X-Received: by 2002:a05:6000:188e:b0:4f1:5768:1422 with SMTP id ffacd0b85a97d-4f157681706mr17546899f8f.39.1798478045551;
        Mon, 28 Dec 2026 09:14:05 -0800 (PST)
Received: from cachyos-x8664 ([79.117.201.6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f15dfa20e7sm19587129f8f.4.2026.12.28.09.14.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 09:14:05 -0800 (PST)
From: Josema <jomadeto@gmail.com>
To: linux-amlogic@lists.infradead.org
Subject: [PATCH v4 2/3] dt-bindings: arm: amlogic: add Magicsee C400 Plus
Date: Mon, 28 Dec 2026 18:14:01 +0100
Message-ID: <20261228171402.4227-2-jomadeto@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261228171402.4227-1-jomadeto@gmail.com>
References: <20261228171402.4227-1-jomadeto@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_091407_627125_FEB56A30 
X-CRM114-Status: UNSURE (   6.76  )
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the board compatible for the Magicsee C400 Plus, an Amlogic S912
(GXM) based TV box.

Signed-off-by: Josema <jomadeto@gmail.com>
---
Changes in v4:
- Drop the redundant "bindings" suffix from the subject.
- Resend as v4 to roll up the fixes.

 Documentation/devicetree/bindings/arm/amlogic.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/arm/amlogic.yaml b/Documentation/devicetree/bindings/arm/amlogic.yaml
index 3c732230bfa1..5e734be14b45 100644
--- a/Documentation/devicetree/bindings/arm/amlogic.yaml
+++ b/Documentation/devicetree/bindings/arm/amlogic.yaml
@@ -133,6 +133,7 @@ properties:
               - khadas,vim2
               - kingnovel,r-box-pro
               - libretech,aml-s912-pc
+              - magicsee,c400-plus
               - minix,neo-u9h
               - nexbox,a1
               - oranth,tx9-pro
-- 
2.98.0


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
