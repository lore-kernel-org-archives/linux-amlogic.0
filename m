Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84669606A682
	for <linux-amlogic@archiver.kernel.org>; Tue, 29 Dec 2026 17:50:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uXL1wzr/;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=aliel.fr header.i=@aliel.fr header.a=rsa-sha256 header.s=courrier-s1 header.b=Vj1kjyB+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:References:Cc:To:Subject:
	From:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=41OBVyhaXFTVq1BIv0CKQvozLzqMYBkAY74Im28veps=; b=uXL1wzr/j9qgpmeWU0EfTy7SzF
	UNCONKz8LUVj5p7xFjj0Ur3ZHV8utE3mbcTG34DGZI8kQKXT9hpwoGiSr3IzACTSbbNZx4uEYLwgX
	wv38Cs8Q6fM7VjDNfjUDYvKtR1AAsXQ5xqu+A/BvAKAfregVa5eAnUaAr9YKpPxaAoU12suwEk7Y6
	lmu00I7wAeibI/tjuwChipvGAAdh31CZxZUmMqPpPg7VIs/z3VwXd1su2Si1qOpz0PhHafikpqdyW
	iEJjC1zc1zeXkLTKQugbg3mVaBwx2hDs+UhGapvIfIrKxjGxPEWxo4sUN8cGet3LWi9/PtT2jspbF
	h5uHIkxw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xibL9-00000004OBV-1aDn;
	Tue, 29 Dec 2026 17:50:27 +0000
Received: from courrier.aliel.fr ([65.21.61.41])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xibL5-00000004O9d-3rVk;
	Tue, 29 Dec 2026 17:50:25 +0000
Message-ID: <4bce4604-f614-4c78-8b36-eaeb04512102@aliel.fr>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aliel.fr;
	s=courrier-s1; t=1798566615;
	bh=tD59vTMrDIOkhdeGPUpwj0EK/fuwm4XxMnnmL9DFztY=;
	h=Date:From:Subject:To:Cc:References:In-Reply-To;
	b=Vj1kjyB+TtKLemO7XR+D8gYgztz/yQtCpF4eFCTovuX7doGiNMQP16/T4Wwhf8qMK
	 +qr8L7j0/NreF2S2vN68sk59fLVzlsP3jya/adzmp6JB6iG2P/XsAFp6QQVRuM8j75
	 9vSsW97tzEetsPwBgTaVviH9pqbOEoXoOrhcue3U=
Date: Tue, 29 Dec 2026 18:50:14 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Ronald Claveau <linux-kernel-dev@aliel.fr>
Subject: Re: [PATCH v7 02/11] dt-bindings: phy: amlogic: add GXBB, GXL and
 G12A HDMI TX PHY
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
 Vinod Koul <vkoul@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-amlogic@lists.infradead.org, linux-phy@lists.infradead.org,
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org
References: <20261228-meson-drm-create-hdmitx-phy-v7-0-69cab331c28c@aliel.fr>
 <20261228-meson-drm-create-hdmitx-phy-v7-2-69cab331c28c@aliel.fr>
 <20261229-jade-curassow-of-development-bb9ae6@quoll>
Content-Language: en-US
In-Reply-To: <20261229-jade-curassow-of-development-bb9ae6@quoll>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_095024_415210_9FC634D9 
X-CRM114-Status: GOOD (  11.71  )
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
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/29/26 09:12, Krzysztof Kozlowski wrote:
> On Mon, Dec 28, 2026 at 06:28:39PM +0100, Ronald Claveau wrote:
>> Extend the existing Meson8 HDMI TX PHY binding to also cover the PHY
>> found on the GXBB, GXL and G12A SoCs, using the following compatible
>> strings:
>>
>>   - amlogic,meson-gxbb-hdmi-tx-phy
>>   - amlogic,meson-gxl-hdmi-tx-phy
>>   - amlogic,meson-g12a-hdmi-tx-phy
>>
>> The PHY is a child of the HHI system controller.
>>
>> Since the binding is no longer specific to the Meson8 family, rename it
>> to amlogic,meson-hdmi-tx-phy.yaml and update its title accordingly.
> 
> Filename must match compatible.
> 

Ok, I will revert to the original name if renaming is discouraged. To
better understand, does the rule for generic names only apply to newly
created files?

According to the bindings guidelines [1] "In case of multiple
compatibles in the binding, use one of the fallbacks or a more generic
name, yet still matching compatible style."


>>
>> Also remove the "clocks" property and drop it from the examples as it is
>> managed by the VPU.
> 
> I don't understand how this is relevant and related. You add new device,
> so old/existing device loses clocks? Really, how?

You're right. Actually the HDMI PHY takes its clock somewhere between
the HDMI PLL dividers OD2 and OD3. As it is not exposed as a standalone
clock in the clock controller bindings yet, I will keep this property
optional in the schema.

[1]
https://docs.kernel.org/devicetree/bindings/writing-bindings.html#typical-cases-and-caveats

-- 
Best regards,
Ronald

_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
