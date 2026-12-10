Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 027D9606A329
	for <linux-amlogic@archiver.kernel.org>; Thu, 10 Dec 2026 14:56:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SEcTxsgb;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=anxD6WJ7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=WlX+S1Vu+Y9lvMeo+J/FfL4iNPtQEA9pa6f1sOo1Hbg=; b=SEcTxsgb7tpyb6zKPGE4ygf4Ak
	SP5SVfBIzaHJvdifUKo5jvR0HAjYzNRywP0Zxgb/NZKoMYJgGrQM/AYx0t0kUj5wtivP6iUiOyQh/
	rpXzJS7KPoxdyLlJZCkMcM1r/xBUgQJaiN1q4MfwlXj+8pAB92LH03PPNOE8F1SqnHR5EKCG4wWiF
	/vMQV7XStF9c62mtnAGV6Lq6/BJO4WmrV6+8NYNNCH6zYU7cMpwTBFoZ4jJorDZVMpqb4CXDCZbHX
	hL+8GFXaenqMhwbRO9pHAXDYd1MPzEAQKJaZ5EzgtKA7kINbx9MTWAMWJnFl8BDekhKi3bJuT3XAo
	SiDElaFg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbfZb-0000000FcEV-41hS;
	Thu, 10 Dec 2026 14:56:43 +0000
Received: from mail-wm1-x331.google.com ([2a00:1450:4864:20::331])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbfZZ-0000000FcDj-1Upc
	for linux-amlogic@lists.infradead.org;
	Thu, 10 Dec 2026 14:56:42 +0000
Received: by mail-wm1-x331.google.com with SMTP id 5b1f17b1804b1-4bb5b8ef642so22426535e9.1
        for <linux-amlogic@lists.infradead.org>; Thu, 10 Dec 2026 06:56:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796914598; x=1797519398; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=g13K3knLzipp4RTRl/GnEndSXKAcissHua2V88+JtOM=;
        b=anxD6WJ7HOwu9yDeBUqq9kRzzc+Edh6a34LJPxDe69po2GK50VmjAoCcpi8p/4FXg8
         2T3tIdH4KDkj23jZ9FKZ9JNaN+2Aokem3rSj7JDAE/L4jiIK1sZt7HtANICwctJ9OklV
         tvpuyxa2KuHVwGzDwip0QuBbx4Ft0urSztTNn4UPCBKcNFmDhd3rJx5CGG4fMAdu9HQf
         cksR8NG+Gx2eeTnhQKzbdkZszZevOWqEdA/UA2DrJEScJ0vRGfg/N4FmhpOkKcG+wxsJ
         3XARQpb/YRHTCxmjghnOdspyPsBBDUd9XapOXrp7AKtgBvwGEA4yRUIX35QvcWLXeuSx
         D2cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796914598; x=1797519398;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=g13K3knLzipp4RTRl/GnEndSXKAcissHua2V88+JtOM=;
        b=bCA2ivXWMayxW9Nlk4nzNtrfcX+L9xFBaYIwbXNdfqprL1zaN1RrQMaKgBFOBDgv7O
         HFb06jeHaqmWUUHQFIUNVO/1G0elScVNs9Ari1Va1qc5i5jtd39gxo8DW3Z1VsfJmGDH
         tF2mO3/4Xyis2R5kBO1jOe4ZIRWLZ84vlwadcdggTT1YerdOsXV88W0vk4JdG+fVrU8r
         uIw82rWmiiZmVKTtaKkbANkbD5rydIqJwxu4RBcaj5hlrTD1TvyzSQAzAxO4Y0uq7M9J
         bgnp8C5sJxF49J9W7R7cTTUJx3KvzV+HqxqND7j078Yun/zX4IgTZaycvWz+i6HxWIHZ
         ZhSA==
X-Forwarded-Encrypted: i=1; AL+hErFA8KhAJOrz1DnxSLoLKlxYm1QPr36yezZ56cJvPD7XUDbWACRd12HUmq2GqtvEfBZRm8cikVWHiXeQG+RV@lists.infradead.org
X-Gm-Message-State: APuU4Z/dj2ovmi8BIXzZJzrBhvhQSqZ5KIXzQexobNqKQzfQzsFiUt+y
	RaYJ7W/84BunX6tmnpd1ystlWUkAp9NyDaUZylj9oHgkQfCyb8dNZqECsHNpEKlfOSw=
X-Gm-Gg: AZFdTZeegn0bkY6hRPbVtSAmR2+7UWL+JG4lPxXG87cS8dWFGVcSxPfGC7l4lelC6Oz
	7E1k5FCVIkrEkqsXNG0xOiJDYUWmRTDsaS2TitXZKn+rUivJzgOx1LtR3A9eyXvAp0hrucX7mI0
	YXu2KIWgHTj3glTDsdV8twXxbRuk9yzexh6G5LWkSwwjZIwuYF+51/93qNVxq9OqOmhGw77lx6z
	8vf/9WqFxytnERj0/LzN2ebQ2Xe6IAMXI1HG9TbZ18KyHj9kHAQyd6JpKltUsKhASMwJY1whAJT
	1TDQEbwy0XwzF7i0AiX2n7zec750SdIRVto4zBaNPRPypu3BWtiDdQAGAySSCGN30BugbFS6Fo3
	pmuFK2aq62U6aarODs1a4/FwNT2mEpSfjxthJRtVpMhcRir5ooLPNehduNZOdif8Boa4xMvOinv
	nohbmDk39mQAYFuHTd0SejtwOFQ04+8nMxpwBHgKgn/YyO9rj98lSzaFQvUPzSRewYqD8KhGjYO
	P1YSOsqLsVFzpxV6xZmqETFcgW39JM5h+/mbwhCw0zErfJNwzV0xPgW/+KiZk/psMilIDBacT6A
	w4JoxuXYP//1PEJRNXs8B6P9akRPqOdZoZXiUTaUm3Qn1fTjW2V8eYhaXzo1djCOqF7kDuScBhC
	PQohc4KA0J0ka0k2m1u7iPGTGH9wZ3mU+a3BMciR8fnfJpRjpPIvoaxms5w==
X-Received: by 2002:a05:600c:8119:b0:4bc:254f:5e1a with SMTP id 5b1f17b1804b1-4bc254f604dmr9136265e9.17.1796914598367;
        Thu, 10 Dec 2026 06:56:38 -0800 (PST)
Received: from macbook.tail959722.ts.net (host-95-246-144-141.retail.telecomitalia.it. [95.246.144.141])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a02e30csm73291825e9.13.2026.12.10.06.56.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:56:37 -0800 (PST)
Date: Thu, 10 Dec 2026 15:56:36 +0100
From: Carlo Caione <ccaione@baylibre.com>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
	Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, 
	linux-amlogic@lists.infradead.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/3] Describe the Amlogic S7 clock controllers
Message-ID: <axq9PXZ3MC1KNUsA@macbook.tail959722.ts.net>
References: <20261123-upstream-s7-clk-dt-v1-0-95f46d67d8b4@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261123-upstream-s7-clk-dt-v1-0-95f46d67d8b4@baylibre.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_065641_419134_2A0BFB4F 
X-CRM114-Status: GOOD (  11.99  )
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
X-Spam-Status: No, score=-4.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 23, 2026 at 10:20:44 +0100, Carlo Caione wrote:
> The S7 clocks come from the firmware, over SCMI, and from the PLL and
> peripherals clock controllers. Add the SCMI node and the two clock
> controllers to the S7 device tree.
> 
> This series depends on the S7 clock controllers series [1], which adds
> the bindings and clock IDs used here. Jerome applied it to clk-amlogic.
> 
> [1] https://lore.kernel.org/all/20261120-upstream-s7-clk-v2-0-856cece3b9f2@baylibre.com/

Hey Neil,
I'm going to push a V2 of this series because I need to fix something
that just came up while working on a platform derived from S7. So feel
free to skip this V1 and just go straight to V2 (submitting that right
away).

Cheers,

--
Carlo Caione
 

_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
