Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 464D5606A31F
	for <linux-amlogic@archiver.kernel.org>; Mon, 28 Dec 2026 12:24:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MrEqKGk8;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qsU6Ivmx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:To:From:Reply-To:Cc:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=77EUpSkf/OnAazax27sX5cEr7Z/qknRAZM4XpLS2YFA=; b=MrEqKGk8pRAx70w+SN9NtqgjfX
	gkviesiFXOBEPARC8f6ca6S6AEJh/pivkGxJLaK3xoKRbNC2cX0yFZZz/7xpX+HKW+VDwRWAypZFw
	NmvoZDNwe6iXCT3K0E/w67a0jG8pnmqe5Gh9j17JX26WhMIZ2pQwv4hjftxUQcJeHFtvNvYUFgj3B
	bkO4AlvCQ/C1Fl08iAEXkjIbRDZiG4GHVGFCzuusM7L+OOvjfGMRVQs3NbcErsLe8yaG7jnOLq6AA
	XgXGoIuf97OliSgvRy3mv6q4c2UXAdWJaid81KSdWzbDfF0sxEEGMCzCdTgy4z0KBopjZEfIB1YPd
	JT0udT6w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi9mM-00000002C8U-42fY;
	Mon, 28 Dec 2026 12:24:42 +0000
Received: from mail-wm1-x32a.google.com ([2a00:1450:4864:20::32a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi9mI-00000002C6k-1MO5
	for linux-amlogic@lists.infradead.org;
	Mon, 28 Dec 2026 12:24:39 +0000
Received: by mail-wm1-x32a.google.com with SMTP id 5b1f17b1804b1-4bdd71a0288so31017715e9.1
        for <linux-amlogic@lists.infradead.org>; Mon, 28 Dec 2026 04:24:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798460676; x=1799065476; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Do62masxjRMMDyNrxEApS+Ov1gK0+ep25TFuI7X7/Z0=;
        b=qsU6IvmxD8MMDPQvaV3b34SyqLa39YoUhcljG2GSD6j60IXigA24XNVuueiMbuJe2q
         XP5/f9kPX4AF//aKpyaWkl3RzgUkda/nLDJAz43WJF6PpmYHU+g1nzkAWV1zD3O+saYW
         kNj+Zv3sYBiV1Uri9Od6ROJuWJZNEjgJBc01/Cd4dBKxOACu+FNewjBvdG7J7OjNyr6H
         Jo5wZRboSz6652eKst85T36nC4c/Uzee6u6U5cSvSGkOCkFombvh/LK0t2+SPD5NIhph
         2KmXVaVG+NGV0/il72Gj4sWYAs1mgW0x+BqFla5mX1L5/CH+2ua3D4DLHtwdZUhHdD4p
         lrfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798460676; x=1799065476;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Do62masxjRMMDyNrxEApS+Ov1gK0+ep25TFuI7X7/Z0=;
        b=q6Uek5u83H1tA8MkhIuQtRhyMZv/cEcAlXVVNaUvnmyHHjQiYmAtKLqEMKt/ncyzhL
         yJfH/4yt6WGOWiiFU47rxdHCsjJ4ljOWmAg3su6F4N8P2VdSP98vY5Q/sP0szBphEHRh
         JjZo7eLBGWIReqrnBjPrTPVsbkEV3ScKI3uLkN5zmZjau7T1xXo++3xEGDPbBNto8Aik
         2EX/Ik18f8PRIO0k/IB8nRuEu37uaVjDxE1lWAEfv99F346yh99v8+t6RWJ/9v6s8XPI
         35iC4DPqivXwSDvqtWBwdfCyr7vWL8GN3f3ZqYhRwW/5cvJCMImIQQUBc6GyKcI4KBsf
         r78A==
X-Gm-Message-State: AB4q+uGLgsgHXRN1aIIeIguk/Brv9WQpQvKonAJy+hRW7i/a8InqCL6g
	QBFIVaQM8Xp7pBUmU8L3drjF/wjkEyWmWpbawmmuo49Ht0BOpSJ4eQyr2kGLZC95
X-Gm-Gg: AZFdTZe4tqNIiD73eT0hGM17Yf9xviHzBrrN/6gSn3nN4U+CRfOtBft2McK92wdCvyL
	vL+wQuqN7aCF59sk+ID+ukPoRdXs1H5oOcr5y/uHu/eMo0d2Q1+TSt3U8DkPT3setMJeAoX4d9o
	bOVU3lf8hJ1+BEQ6WlbKd4egoMaZpZjbFO6vz4rr2nt84KSDchjOcDh+W1sCNDX0rLUrnmHfWUK
	lxXz66S/E2IpR6XpH4cpAJrZJC38GQZSrtdoKRMU/VgstmtM5rllgzWTQ4iVwhU0/WRrS2c2kqb
	BtD/YMdlo8KoU95ZQXW/zSviFQKqt+zbQEl1NAulEjkwJ60w0Lj/RPkXNxuZV75/leWMxzSkgBd
	fKurBdg3pb9R1fAyPGssRe/stzQHuyaQvbFGuNSCys6Ra0CTL4ybD9XK0RoUciF0TvCVitS5JzF
	++/8WlwTwYR772gs8rHRnW5K/ApFD9qYpVZ9RpK2q7jTWUM6zK54VzPQBTFvSVq53rgGIoQlOq+
	HtUofoBZYmxtr9xVO9yHPTV1OopZjw0zJmfyRn+ttHYqgydy/dMC/50hZw1lpa6XMOWvOsYvNR8
	JVrnDGB5SwNVCaDkvoRxwdOABRusKalT0O/+2S1KToul1CNntYg=
X-Received: by 2002:a05:600c:4616:b0:4bd:8206:e828 with SMTP id 5b1f17b1804b1-4bdccf5d191mr243887185e9.12.1798460676403;
        Mon, 28 Dec 2026 04:24:36 -0800 (PST)
Received: from cachyos-x8664 ([79.117.201.6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee238c2f9sm59986904f8f.57.2026.12.28.04.24.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 04:24:35 -0800 (PST)
From: Josema <jomadeto@gmail.com>
To: linux-amlogic@lists.infradead.org
Subject: [PATCH 2/3] dt-bindings: arm: amlogic: add Magicsee C400 Plus bindings
Date: Mon, 28 Dec 2026 13:24:32 +0100
Message-ID: <20261228122433.895908-2-jomadeto@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261228122433.895908-1-jomadeto@gmail.com>
References: <20261228122433.895908-1-jomadeto@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_042438_360047_51FC26AE 
X-CRM114-Status: UNSURE (   6.77  )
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
