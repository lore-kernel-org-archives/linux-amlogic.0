Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 584EA606A32D
	for <linux-amlogic@archiver.kernel.org>; Wed,  9 Dec 2026 08:28:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=orcgHVQO;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=AC5DrYqU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Date:Message-Id:Subject:
	References:In-Reply-To:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=rvyKfmIPzo3/4Z89HJ7MDPgb3TrnmXTRJCbrx9QTkrA=; b=orcgHVQOXML5OII2j/2SlL6Trx
	kriaPTEGqCkqSgIwCYD2bjQPCUPp9IhzHiGOeLFkGvXynNJ/a5GthUtL0m6TxpQq1igCSY2Ojs9L4
	iz6cWDhJsI9RWKM50mffp2YTnJyk4IQ3amZewjKPe/pSbtxSXifiKawvPrqxQSc2CmdaIllkJl0CF
	JKKZ5rbA0tRv5wAht1JGHyuG59O1izzrnp1lOPKX78Fhf+M0forHIzGOEdPECNro6R9ac8hx5+nBj
	OGML+0Et4wAAUDrRjKZXZ4b/lfsi3QxLP4iw8DCT65+tIzMRAVSOqG+58s0F5pNWFzNv/XSZ50KSb
	3VfUAITw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbD2a-0000000BFEf-1d8T;
	Wed, 09 Dec 2026 08:28:44 +0000
Received: from mail-wm1-x334.google.com ([2a00:1450:4864:20::334])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbD2P-0000000BFAv-2rtr
	for linux-amlogic@lists.infradead.org;
	Wed, 09 Dec 2026 08:28:42 +0000
Received: by mail-wm1-x334.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so2843075e9.3
        for <linux-amlogic@lists.infradead.org>; Wed, 09 Dec 2026 00:28:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796804912; x=1797409712; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vCXCe5dLkQYBTUd+NDA05NXKr4iU7IRED80wnsz3ga0=;
        b=AC5DrYqUSJAeIlG9KulNZadjtHWNO9gOIHnJuxbuQPbUKOzu5zd7vdLPGqZ4gwafWy
         iuLdlquO49IDZJShaoxjVJDiCcCN8J+Neh6XsjzLFF2YZS0gwSbXPb6YdCGtHgSfV8mD
         dOgC5Dhi7ZxhXL7/2v1ntZQW981OMcIZU8h2p3cvzkg5qxaIrW3EJCcjepz5pxJjN4kc
         Hs/Aq9JvF7V4z+Wtmp4Te5DwQDSUrOUL8EE8d40VevrTtFQoUyi6RAecwgnvkDgWdYrH
         O6HNS3y2H+4y3r2N7Jkt3wQo8zfSD2OoheCCkmcM00B1ql8eR2MQ/jmSfdC3Mjl8dDqZ
         UMZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796804912; x=1797409712;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vCXCe5dLkQYBTUd+NDA05NXKr4iU7IRED80wnsz3ga0=;
        b=f0F0iMGnivdJ8uVH/MehkRByw9d5fkqOVv5T8m12dEXwLEy2wFxdKqispBjQYcYJoK
         CYFaICbEUs7ezsmQNolbv0k87DnTkDCQQSXLwhFKKuTg6/i5P2X6S0OQED2haE54TGbz
         7d6qQcpjh6mpH4pk2eJzSWIxZO7pC5wsH21/MxVIAkJXwN2EaGF5V+agPDepaNxPevkn
         Zlslr98ovHshAzTiU0Ii3tHgUcgByY63wyNgaGhMKuua3SVXCFaINYdMzOFQQow027kR
         whzr+uOXZVI/3U24wVN89CtVO0tjG8fB+Vu1FtnbMX8X3NogMfcYmWRY67pu0e6k2hhj
         mypg==
X-Forwarded-Encrypted: i=1; AL+hErGW1mY8VzpXn8yPMyX3D0sihQAESwtnCJFURm0KLKChsyVUndRRDy2cN3r+z+zrFOtKROBejqcDAHH7+ocQ@lists.infradead.org
X-Gm-Message-State: APuU4Z9H2+Jg3Mnrf9YSUigYqfq0vH9Od2kngUdkuW/Ao1RNkhmkVUJA
	Py9n2zbZ5G7fiRbdVXJfl06A/hNRXcH672WFDCyfAOqnW4LzKmNYnMgy523W0SC7L/E=
X-Gm-Gg: AZFdTZeewNDk2Pxh2mBt+vEtJ2CQ2AMXchNFVrQ2GUb8mTRlKK9e1gz70t16tPi5Lmt
	VsaChInRddp+eyW7R3pinesY2kZJ8JH5ph+GbMBm1uK+RChmp9Ia7CmHr2Ygelmq/AK9QUwsj2l
	uqaHeHgm5/gUZPmG9eIMDyFk48Gr6GsGPZm1GPoczhdiGDLAhtakXYPuwOduvl38eUqFbn67VdS
	S/NNSRD2QPziGDFSEHPQaGZdXFtIYJOXXNw64cGDDF7Axc9czr5F1FgfFl2Q4cqYL3/LQsK6YDV
	UgTcsC6GccqbHj3b5ExQvjtiU0NYsaUs3D8opoqD3KXjETwp1dxX2cKAF6MxglLohv+uuvIMpuF
	gKQrEh98h46fNyW6sdsONcwveyeG0NL/HLb8FXFhyG6JhFhQ9rf6VuSNbByg1a5qDfFU9zXCgSn
	jabHtNVsoOMjK19aFG/QhcYvthohmecYIzjsmjOw/g7pAj2v2hSFziLT6En6bO5Vnf7XYNVP5u4
	69jMXaebu3xngxQreDpyLzFLT9bp/lFvAxggCceE420BfzewZw8aTPlaNSYkaz/cuNbU6ozzAGJ
	/s38qc3sOfbtrYPPv8SQ6gUoetseVb/ZiASx1nob8ilkphrxzHE=
X-Received: by 2002:a05:600c:3489:b0:4bb:d8f0:2088 with SMTP id 5b1f17b1804b1-4bc0ecc4d19mr35575425e9.4.1796804911512;
        Wed, 09 Dec 2026 00:28:31 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:52eb:f6ff:feb3:451a])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc0ed6441esm20044785e9.0.2026.12.09.00.28.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 00:28:30 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
To: Zinan Zhou <zinan@mieulab.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
In-Reply-To: <20260718090710.70534-1-zinan@mieulab.com>
References: <20260718090710.70534-1-zinan@mieulab.com>
Subject: Re: [PATCH] drm/meson: constrain the DW-HDMI regmap range
Message-Id: <179680491056.738493.7254228410067024072.b4-ty@b4>
Date: Wed, 09 Dec 2026 09:28:30 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_002840_373033_3E0FB0A7 
X-CRM114-Status: UNSURE (   6.17  )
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
X-Spam-Status: No, score=-7.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On Sat, 18 Jul 2026 18:07:10 +0900, Zinan Zhou wrote:
> The DesignWare HDMI regmap declares 0x10000 as its inclusive maximum
> register. A regmap traversal can consequently read one byte past the
> directly mapped G12A 64 KiB resource. It also treats the Meson TOP window
> from offset 0x8000 as DWC registers. On the older indirect interface, the
> address is truncated to 16 bits and aliases register zero.
> 
> Limit the regmap to 0x7e12, the last register defined by the supported
> Synopsys HDMI controller. This also keeps register iteration below the
> Meson TOP register window at offset 0x8000.
> 
> [...]

Thanks, Applied to https://gitlab.freedesktop.org/drm/misc/kernel.git (drm-misc-fixes)

[1/1] drm/meson: constrain the DW-HDMI regmap range
      https://gitlab.freedesktop.org/drm/misc/kernel/-/commit/8ae1fdeacbe4c5b690e0bd4eba43003bd18f6079

-- 
Neil


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
