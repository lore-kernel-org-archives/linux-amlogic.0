Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B2A4606A32C
	for <linux-amlogic@archiver.kernel.org>; Thu,  3 Dec 2026 19:59:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=i6LzBUra;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=KgVAJU0E;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=pPWqNKVO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:Subject:
	MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=pnlS/4YFjnWz7BXn5fCWHzqZFDe0YMRxylAdCZqKif8=; b=i6LzBUraDEZl48ExBqcWZCWzAo
	epdlWC+KSnkaiQ7zc2Aiop2ZKCfmcUODkY+OLGVQdJy+5AffvpAmdKQ2Pz7RqgDH2NAT2N441M1Vl
	heLne81Z58tkoiaS4gOuQ2XPAVfnxZCpUuvBafnrcF1S24ZmNb+JQx6WCJ0nfAQh3LfbmuUiLY31F
	MyF14I1U+zhOcuo0TADdmS7sYwPNTiEADKZK5fpU9xrTf3eOOJbF++k336yE+CoPCWYR7RnEkftlr
	3AOFQn0/aljV4XNP1NeOvEGNdKXdShLvnzTnl3GGrU64zKXgx0/0r1+z1j83MFetD12sZXEO4OuBI
	DxDVkUDA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZCxX-0000000FtEm-3lLg;
	Thu, 03 Dec 2026 19:59:15 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZCxI-0000000FsqO-0B1I
	for linux-amlogic@bombadil.infradead.org;
	Thu, 03 Dec 2026 19:59:00 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:Content-Type
	:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:Message-ID:
	Sender:Reply-To:Content-ID:Content-Description;
	bh=99I528MsA6bjPgayuua7RMYeJBXG7xBjmWq+NCUNlPk=; b=KgVAJU0E/GqqLvELKU1oNignwT
	tyxkCfEizRJYynJ6GZZekmzy0DCUigKT073V/K0fNc0/gB3w8mPQloh0iRKp2nESXJW/l6nJDQbl0
	lNsCfa7FGgJHoqbiJORTv+poBHWUg+lDKdpOBBGcgacEKnnttRv3zsE1p7qKqGOKPMujByjKd1XNF
	k+pyahF4eMjta0WVn43AuK60HvlYBcqz9GYumFem+vzqC6fZItK80xLndjZ2Ya6p6F+8+R/WzjGTf
	98JfpkyG5o7knfDEJygLEraZ9TrmzdpBsB+rCrB8cTomYYDnsHJTya14QVc29dqJO79iia0uVm+0Q
	hdRi0DbQ==;
Received: from mail-yw1-x112a.google.com ([2607:f8b0:4864:20::112a])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZCxD-0000000Ddzl-3O53
	for linux-amlogic@lists.infradead.org;
	Thu, 03 Dec 2026 19:58:58 +0000
Received: by mail-yw1-x112a.google.com with SMTP id 00721157ae682-8b0ca1ebc8bso1560737b3.2
        for <linux-amlogic@lists.infradead.org>; Thu, 03 Dec 2026 11:58:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796327933; x=1796932733; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=99I528MsA6bjPgayuua7RMYeJBXG7xBjmWq+NCUNlPk=;
        b=pPWqNKVODFdrUAbXose5VwbDju9QMwPsFCaliIWr5WsTbXrjjgbhLPCTteuK5iCU7W
         tp3di/5NSSt4/ND6zJf+rBv/ADDNY6Z74HADCCs1r+CFtExmh6pkb85TfcploYM3eiUO
         73x/CJfpn1+dVMBNiySeip8zMTEY7s99yheZWi8IRWqktQaZkGyPEApaBGTKRSGZhc4+
         QsccOFOuiiNFTxBvA7X/0+MjrrcFroXbBaQIaWSdDta241xHK3VWPONo93r47tqozsvr
         jKdssRk/is0BdN8d4wOf26It8oAAAPKeD4mdhB5SEiHp0wUlTrU9L4WFF748y84mclZY
         kmnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796327933; x=1796932733;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=99I528MsA6bjPgayuua7RMYeJBXG7xBjmWq+NCUNlPk=;
        b=GqWbwwFIKOBhOK/2846YdhZvhaeynPWjwna4zTZ1KXWOr/WMez8KC54ysH4TBoqWDx
         KxMsQfYbxbIUeDhgZs3cNczYxmxOYaYnBqLOqeZerf3BIS6lTM0BYdTJY1Q6MAaKF+vb
         Ba07Qxfhz9qNj1S3vfH7hoUGV8v2fjOtmRaHjM1k1k0aJOeDQt6KAoi+IgwyMu0OZiGf
         3LK8JHd4JWv7cHyZ9lLVo1rKoc0oTC0EZ/6n+TSM6ulpbMBNiMnyJGLTGQbx3q0T87y+
         XjConD3Rho2nSsIGXJumjEDye+xPLtUE44oBRJSd4xigG1OOIAMCwsHbgFmbZJrYs46V
         7I9g==
X-Forwarded-Encrypted: i=1; AL+hErEQd5wTLkj8fX/PzjcGw/vyeUIrFoL2fEsZqDykMhF/vR1a8z4mi65fTvC2lOpwZZkZhWSYHnZYRoBrJGzm@lists.infradead.org
X-Gm-Message-State: APuU4Z8A7elIapHFzvL3EaSfXv9Y6GKgtuIj8zSOglzY2ILe4xmR4Kgd
	Md/IsmVpISWSybL7GRKvNqVuLugDCx8lQcY0dLDfSsfo3vlirSDhQoZSd8gyPVyCnfU=
X-Gm-Gg: AZFdTZcffCC5aVfAkzKLEWFXRtECTK8qGeig43XqGFN37WsTAsu6oT9XSvLwdiSUPj0
	XxezlxB//9EcskyfXYOgwPnoP6owrJeu96rf0WFwS+VlG1rBYTGQivhW1J8uhIU+U+XwGEcYM0A
	l9Li26P4HSyt1SokahE+GGUT4onB1CAWYrZctsH5X5/U4qtWmEM70gPayXLWYwuN/U8CxgPJr0u
	A0Ojq7pMJwko8y1+mPFgbIi8pL+gWf5q3ElFdM836EJuTSLYS/gll/oPU+LXYVXcetTTvQHKepQ
	L0d0zG8GvfK0foQQ1WiVGIhfKe/tkQ+oX7LpFh96pAjk+ETTUDG742ZSEVwIY9GGe/W7vMN0qP1
	ALkGpOBDtHkckdgmksvjJ5mABZ5puBtmcLlKGxA9LvF5xN0N4zGwojAtfrKGX5c2ovVc5veVR7n
	6POU8OboI2KILdhmIKB6Eqm2HFzS9HjDcPCnfQGKwQPPEl/EQIfNheO+M5DFpysE7B5Xt2QufKG
	0vw6EPLiud1sY2zUJj5um2xek+o3UeOpLWmckZS86dHeT/rLSd/vHQrMLu/ayR8G2h4TTv5AC8l
	h/Js5ivrULZViCX0qo+mC3CJIpyhEBZw6ygDM/fSg/q5NlX4luI0UMk1EtEwbuZ7CoVA/FpLfQ7
	3h2dKkv/+Tde5HQjGztcmeS/+WBA=
X-Received: by 2002:a05:690c:6512:b0:8b1:60a1:cd3c with SMTP id 00721157ae682-8b5204dd9bbmr249705797b3.41.1796327933624;
        Thu, 03 Dec 2026 11:58:53 -0800 (PST)
Received: from ?IPV6:2a01:e0a:e50:3860::642d:5bda? ([2a01:e0a:e50:3860::642d:5bda])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b5202dd36dsm174215667b3.26.2026.12.03.11.58.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 11:58:53 -0800 (PST)
Message-ID: <734f3ab8-9569-4cac-8ea0-d33edd9e6af3@baylibre.com>
Date: Thu, 3 Dec 2026 20:58:49 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 0/9] drm/meson: add a second RGB plane on G12A
To: Neil Armstrong <neil.armstrong@linaro.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, Simona Vetter <simona.vetter@ffwll.ch>
References: <20261203-meson-g12a-osd2-v2-0-8a4a57d32e20@baylibre.com>
 <f6fd5020-f64f-484b-a922-e8ff207c3626@linaro.org>
Content-Language: fr
From: Guillaume La Roque <glaroque@baylibre.com>
In-Reply-To: <f6fd5020-f64f-484b-a922-e8ff207c3626@linaro.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_195855_728789_3B4B593F 
X-CRM114-Status: UNSURE (   5.28  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -0.2 (/)
X-BeenThere: linux-amlogic@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-amlogic.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-amlogic/>
List-Post: <mailto:linux-amlogic@lists.infradead.org>
List-Help: <mailto:linux-amlogic-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-amlogic>,
 <mailto:linux-amlogic-request@lists.infradead.org?subject=subscribe>
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Sender: "linux-amlogic" <linux-amlogic-bounces@lists.infradead.org>
X-Spam-Status: No, score=-5.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

TGUgMDMvMTIvMjAyNiDDoCAyMDozOCwgTmVpbCBBcm1zdHJvbmcgYSDDqWNyaXTCoDoKPiBQbGVh
c2UgcmViYXNlIG9uIGRybS1taXNjLW5leHQKPgo+IE5laWwgCgpvcHMgc29ycnkgaSBzZW5kIHYz
CgoKR3VpbGxhdW1lCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX18KbGludXgtYW1sb2dpYyBtYWlsaW5nIGxpc3QKbGludXgtYW1sb2dpY0BsaXN0cy5pbmZy
YWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGlu
dXgtYW1sb2dpYwo=
