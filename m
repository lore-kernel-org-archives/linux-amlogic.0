Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE6A6606A682
	for <linux-amlogic@archiver.kernel.org>; Sat,  5 Dec 2026 15:17:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ngzask+o;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=mieulab.com header.i=@mieulab.com header.a=rsa-sha256 header.s=key1 header.b=NaZZEOKP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:References:In-Reply-To:Cc:To:Subject:
	Message-ID:From:Date:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=pISL52spTA1OGdVah8GYO5YMWfWw9AytXYT9p2jBze8=; b=Ngzask+oADGT/Hs2lin2wXywev
	5u4FOMYwFw3vDtsddxeyvM7kfL5EWCaZKPc8OgfGcmpBPPzsj4SemqrqO1BUXRqw9962VA4B3NPsR
	/cx5vli/gJ0FQkxXI6S5cnMF5X5SzyCCllafRVngfZp7Yvnm7qjkuKShIxWuHFC3JtGdAr+1oruSl
	Bwwv2WjvcOL9pPVJ1BBj5j8CfsbXfnK60eNDbohju3BencBYN8fu2Qy8LoqhZa1ArkeNzo78XXCTU
	tF4jwmmjq+s6r6jsXdMtWDdgVX5xgVgu5UamRnzF/TMFtQYGUt5AaPZ4HOWQnoLfCxJ5oWcX0LHQd
	34YVUnDQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZrWI-00000002acV-3wWd;
	Sat, 05 Dec 2026 15:17:50 +0000
Received: from out-64.mta1.migadu.com ([2001:41d0:203:375::40] helo=mta1.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZrWG-00000002abQ-16uK
	for linux-amlogic@lists.infradead.org;
	Sat, 05 Dec 2026 15:17:49 +0000
X-Envelope-To: linux-amlogic@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=Mm7GWle9Jw9kaCB0m1qr1qQpzOoWlhjm5PZa7nPzPtE=;
 c=simple/simple; d=mieulab.com;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796483866; v=1; x=1797088666;
 b=NaZZEOKP853R70/poryqEeBzRuhPSzmdFE/9aAxKtJPv0t5IZw7wXsIE+bkV/gh9P4OY39Lb
 RvtS/r4bEYLEqfrx2Qi1RAV0iVIIeb2mpO2fhowftSlvC1FJCgtIWPMjfBne9vIyjefV/K2UUvt
 mscYwAWUcxfnDfar8m1ApsAEyxjq51LuuYOGojkF+Ra12A+U7DFtUSaX51AKqvkuAqGt4sZgnv5
 nq3s8SIIzNf1DNcGHHuHFUmsA64MVhY5jmr3YWZW9T5MqPvi2/EoW0QiNNUy3/evoryIvTnsTEL
 14XvaY7Kujz0JvWGMXJ5wk3QTcZIrGrrGzG+/4kgGQC4A==
X-Envelope-To: linux-amlogic@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id 2ea0d1a782be4478;
	Sat, 05 Dec 2026 15:17:46 +0000
X-Mizu-Trace-ID: 2ea0d1a782be4478
X-Migadu-Flow: FLOW_OUT
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 05 Dec 2026 15:17:45 +0000
From: zinan@mieulab.com
Message-ID: <e798fca4f10331d4dacb80722925fa061fcd7202@mieulab.com>
TLS-Required: No
Subject: Re: [RFC PATCH 0/2] drm/meson: add HDMI support for GXLX2
To: "Neil Armstrong" <neil.armstrong@linaro.org>
Cc: "Rob Herring" <robh@kernel.org>, "Krzysztof Kozlowski"
 <krzk+dt@kernel.org>, "Conor Dooley" <conor+dt@kernel.org>, "Maarten
 Lankhorst" <maarten.lankhorst@linux.intel.com>, "Maxime Ripard"
 <mripard@kernel.org>, "Thomas Zimmermann" <tzimmermann@suse.de>, "David
 Airlie" <airlied@gmail.com>, "Simona Vetter" <simona@ffwll.ch>, "Kevin
 Hilman" <khilman@baylibre.com>, "Jerome Brunet" <jbrunet@baylibre.com>,
 "Martin Blumenstingl" <martin.blumenstingl@googlemail.com>,
 dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org
In-Reply-To: <afcf78be-b017-485c-8e11-402b0948c9f8@linaro.org>
References: <20260718111527.119231-1-zinan@mieulab.com>
 <ac5ef957c03ab3bf3fdb464680f3b024a883aefa@mieulab.com>
 <afcf78be-b017-485c-8e11-402b0948c9f8@linaro.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261205_071748_446583_371CFFFF 
X-CRM114-Status: UNSURE (   2.41  )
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
X-Spam-Status: No, score=-4.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Please rebase on https://lore.kernel.org/all/20261123-meson-drm-create-hdmitx-phy-v4-0-3fb94f5534ca@aliel.fr/ and adapt your patch.

Hi Neil,

Thanks for pointing me to Ronald's series. I rebased the GXLX2 HDMI
changes onto v6 and posted the revised RFC:
https://lists.infradead.org/pipermail/linux-amlogic/2026-December/031503.html

On the HG680-LC, I tested 2560x1440 at 74.97 Hz (304.250 MHz), which
exercises the GXLX2-specific PHY setting. Stereo HDMI audio also
worked at 2560x1440 at 59.95 Hz.

Thanks,
Zinan

_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
