Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4969606A31F
	for <linux-amlogic@archiver.kernel.org>; Wed, 30 Dec 2026 13:19:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZQoViX+U;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cvptWvP2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=S429E9Tf7pwxFVc1GWkkqUAEleddSisuTYktrHF0c60=; b=ZQoViX+Uh4efHhbPCW8xrdLYTy
	lDMaq78dp36ZJgzf77F6x5ZIVd6CwKJlVKfRC1hpEGJ92Nv9j2nuy3eJvAhW9/6wj/LZ5cupWUpQ5
	Dxsrnp0+pXWTvm2xL8hnMv1Lx17rxU0/p/r6/eltAwPVGD39KDXXA/MaAeR3flliJG2h5fErEEN1y
	27kGmsT4TF5FRFtKMEwa94RLEvUVrRnDHZxhZUJwf/XQXNw6/8ihmojmfO7dZHHR7c5XCultek1BR
	arycTCUVT6WyS18lh1xJtuP8HT9uujg+jD7cDUqUQIHoBfFlRI2ynI7/hKeTtEcMe2NjP4gDOFOyd
	m3CnxAmQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xitad-00000005gGF-2ZmR;
	Wed, 30 Dec 2026 13:19:39 +0000
Received: from mail-wr1-x42b.google.com ([2a00:1450:4864:20::42b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xitab-00000005gF8-2SaI
	for linux-amlogic@lists.infradead.org;
	Wed, 30 Dec 2026 13:19:38 +0000
Received: by mail-wr1-x42b.google.com with SMTP id ffacd0b85a97d-4efb90d8790so4617189f8f.0
        for <linux-amlogic@lists.infradead.org>; Wed, 30 Dec 2026 05:19:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798636776; x=1799241576; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hchyGhMf3Moje023MUg53+5jJaQgdi9trj/BBzzuG/w=;
        b=cvptWvP2LP9y63SBEjpxyJ3SecSTpGPxoDSljyhQojYw4DiMfSwfmGnvAdHM3g6h4y
         ICdpCsPRIQdeK1ZtQSMtgKdlKdjbvtLS+Y7h48g21pHX0wySGn7D3SNegn+VqFzkd+3P
         /tI3o+9bnwA86HrZBfG5ePnvd2Gm6rh+C6CiNsQh5i9Xp/vAi8g/umU9fxY1yasEXuym
         /Mq/CqYc4WJySSIUp+cNzqK4jDLhcpHca0MYkOhE+q8RLxFulA7GkyhsELBh/ZqXy5l7
         ex8FB7Y0+ew6OqdUMzEgPsJcTIHMrxgXMdV3bZrUtMiCbNDnZZlsx3ATPmFaoehv4xxL
         j2tQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798636776; x=1799241576;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hchyGhMf3Moje023MUg53+5jJaQgdi9trj/BBzzuG/w=;
        b=rgtnliL6Yhy0wSDry2h8t4M8RJ7VtBOgmWE+bF0R5ruVzD+s8Luje/wTb74nzQ7V9b
         MVG2u3HxIzn8jxIM/6KqdHTT/30t3DGNEXuFFGKg6T8T62qiFzQrh/Qbeh//nn+ouO2J
         k/KXtlulYG7J90ox8gCah//MH6ws9Hdz5XLMda2oxBLRbMX3LnjE7T05wJiWI/GpYmoO
         GiqwaXJPFrXjnT2DbKzgg4nURm3TSnOAGh5kkr7T1E3HoJ7POIro//thG20x6k/rCl8x
         LNwMJIt08JmMhjXVKC3dT4y/FEiMgrQ/LHVHcSVClFyu5jvjTNNzi5/xIGLRNl+6MtQL
         bggQ==
X-Forwarded-Encrypted: i=1; AL+hErHpmFYXFQIK0TNrxKGOnxPVLANSx92Rc9LLQAwSIasGgtR9QmXaBCs2buEVfUPaxUKilOUS7a22S1HS1KAU@lists.infradead.org
X-Gm-Message-State: AB4q+uH0riBkRuxL0KmstZHmeuHGNOoZGg4KXOVLwb4eUDUmiSK/zJrX
	hSFXdNqLQnIdkbNvL+P2V+km/28RE9UFABBntp9I4FoMCu2maDLZdi6X
X-Gm-Gg: AZFdTZdNCXOeYNUbVF/8N90Ej3hMsH2T0w5XX3HE43eyCrApO9vOrN2b3UE6jwKSzST
	KqVMZ2rwuGD8T5hC9Bpd8zZx3ImxTAapEG2euMsBcphBRpV/K1DyIxsBZ9XbovNHBUNeQ6xiOo+
	PdxMe1dLIkXoW+MAR6Polsg9QDC7VV6izeJSkdumBwIRzhEwen1Ie4xrppJy4hBK2PxLNzNCzfG
	RlOYkLnyRjBDv7/RJ+gu7K4rqwFQPqzNzTpZyBrvPohxjKHU7VQLjNuQrRUZHt5Rq1FqZUFcPQL
	9plHPPqVm6pSWuv2VAJ+UoB+n2B+MfE0FosmRBym34IQs4m4JMs/x9pJ2/EaKsnGJ7cjSz3wf/B
	OMuH3tdprOKd0wTlYkVDyT5LLiblxZjjJEaR8rbKvTpPsXzHUsioP265++9JjN8g9H2fMFSQEPH
	c9nGTQlHKlx06YbvEg1y2FF5VEYGY6cDtHj/DAk0hzZ+MQ2OcIlKfeNPjcTVzqV4xAZaAo/d/6E
	mw5V5aLHpVHxznF7BrYVKjhN427KHZ6ikutN/Gd7AOSi6JzYq+ceMonGcmxRTpvtej+8PsytljU
	BXuknVqYBLwKo1qYMW+vA8/L6/9tzeIXDRc2PsWAWjBvVczKJga4+mb1hBZbAFss4BWPzRIPVwb
	D3DA6dVml6r+d
X-Received: by 2002:a5d:5f92:0:b0:4f1:6d66:1e53 with SMTP id ffacd0b85a97d-4f16d661f83mr13647968f8f.42.1798636775467;
        Wed, 30 Dec 2026 05:19:35 -0800 (PST)
Received: from localhost.localdomain ([79.117.198.103])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1426d1134sm46532709f8f.35.2026.12.30.05.19.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 05:19:34 -0800 (PST)
From: Jose Nieto <jnieto.alaber@gmail.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	linux-amlogic@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] arm64: dts: amlogic: khadas-vim3: add SPI NOR flash overlay
Date: Wed, 30 Dec 2026 14:19:30 +0100
Message-ID: <20261230131930.430874-1-jnieto.alaber@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261124111333.33734-1-jnieto.alaber@gmail.com>
References: <20261103164730.160593-1-jnieto.alaber@gmail.com> <20261124111333.33734-1-jnieto.alaber@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_051937_630764_2DC8CE56 
X-CRM114-Status: UNSURE (   7.25  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.1 (-)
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
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Neil, Kevin,

This v2 has Neil's Reviewed-by from Nov 24, but I don't see it in
amlogic-arm64-dt-for-v7.5 (up to 49db8ad2807a) nor in linux-next.
Did it miss the queue? Is there still a chance to include it for v7.5,
or should it be queued for v7.6?

Thanks,
Jose

_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
