Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7873F606A31D
	for <linux-amlogic@archiver.kernel.org>; Wed, 16 Dec 2026 15:47:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OZAM1q9M
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=UBa/uc/OGUIfupnFlHu08EjMBhvX2UL+67cUBSu3xgo=; b=OZAM1q9MgQd7cz0/aJdBBIh2vS
	JWY6diFZwqtaw18Mn5wuQh9o3XdB845mEzGb9HFt5w5ohitXSi8BeyU823iVUW9XFdezwYNiP178U
	dgga9MNbU4qPWkQXID1OgvYkJr9r+jd/Olm7kJZzf2g/HhsRybxpnMRGSi88dOTa30Sd95J3Bo/ds
	w59krtT6WCUh8zXxwBx7j3F5yidNj4W/1mXXP2ow7Rf7SbaXeacTp9UMMCIDi1Sik3LhTiEass7iH
	XSZOjUHh2gU9SbsGTie6T9mQWEx/NeYhFJLXD2A/SeYsqp0XCsCy41dqhCiMXDAFj0GoBLBksUGab
	T+ehwRwA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdrED-0000000EDsm-0wL2;
	Wed, 16 Dec 2026 15:47:41 +0000
Received: from mail-wr1-f45.google.com ([209.85.221.45])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdrE3-0000000EDrE-1eLD
	for linux-amlogic@lists.infradead.org;
	Wed, 16 Dec 2026 15:47:36 +0000
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4a42b34e930so1719454f8f.2
        for <linux-amlogic@lists.infradead.org>; Wed, 16 Dec 2026 07:47:30 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797436049; x=1798040849;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Yf7saH7Jf1lpgjm1dkk5CoEzuj/1nT3jN+v1cGKQTDA=;
        b=SmDNpjWvbefBPx5Q4F28DP0Fk6lsERIsPxbyxXM0GETQ/9PPYHVOfmhflqtzzvwtmw
         qa5Zc2HdMFPieynXtxh3QXgK/qOQtYQagjoQbOJftYusM4/WpU48pTpm241LxZAVqIJO
         ASQZKZTXCEFJgzqNvOqwkqLMsGT+Abqn7FRPIX61jaiEQ/wLAAq3BeNFA+6tne4IleWg
         H/lxmuKF/i9vXqKSj3lSEk3FOzCydBTkQ9AoqtJhKFZvt1rxMyLUyiH9/tQwtXY77m9a
         tlYguxPS8ZNRh96ek/6AnFwGxjM0K8M5sOAlfX6khcgJa7FFi4TyiVFo7wVRzjpeNoRX
         R3Qg==
X-Forwarded-Encrypted: i=1; AL+hErGqObOxsuyo8QnPt1bQJVAF1SZ8AHh1oQiadkk7zS7i5W1JajPYo9nxt2izsHFHh2D21UcsMmmFi/DYoMOz@lists.infradead.org
X-Gm-Message-State: AB4q+uEfx1KICRyi6IytLzvUtWNJUWd/0ythPtQEav+GeuhCM9Nil5gA
	K3IeOqX2BXr1H8c5ewA8SxYAdZNdDzJo6R9afe1BOsAfSyNLb0DukrSe
X-Gm-Gg: AZFdTZfqaV0yBNvx3ITLkkZqsah1K0Ya8TQK9k8jrV35oEdFQ7ceAbxd0+CM69oPRdo
	YpwNHZBzH1CZXuyQ1ZyESlp1OllItLu2bUHGCv9eh2sDvhMGhyaXCSIEvk7U5HWsduopKnMrTnx
	fKozgeCXHSSVCqOk9w4nTUDrQE3Bsr0eIah252rJ6b00iOetLLSrX4tWI1GN0ZYOxR/wT+2AmLl
	Vs+jLD1y+NEUWZKEBJtdWcZLPB6vQEBR/LAjHuosZPIsYhiBJssTDIdPgjVm0h7v5ham5ijEp0V
	TzRDOLnFtffSKure0LS8Vgoy6xvffeQv3vW6WUwashZxR8zAnJrJB4pRimhEb+0cpXExgRmKh5n
	X7A+rUg5hD9VWOllU+Cgg888CapPYIZ6AIcGcUdjgNghsyZR742xriEPjw8fqnpXT70oICgPFph
	zUVe2LFrigec3/YTQQqSag85z/SKfJ6N/BJPcKdN/yZiEowJUdSaGTkBigiGBjcuyiz2WDDdzG5
	F3zyi0SGidAYYE1BC0Kfv26hgp9BLNLVy1QDVtSGmJBxK9LQLnTqDI0zUbKoOnkYEDXmYk/eKKn
	XUfswu6hbl5cOnE7TUI4QS3NeiHgDn9igQOSYDLQr+19vjyqHLp1XVdaJ3E4DcrEJW20HBydbbi
	vFG/AdH8THhGMXaLzkCw0t9nLdgyV9NHlwQyexicrsPYWkIn2oLZ6eM5qONySllSSd0A=
X-Received: by 2002:a05:6000:18a5:b0:4c3:5e14:c4 with SMTP id ffacd0b85a97d-4ea5bc73449mr6258038f8f.11.1797436049390;
        Wed, 16 Dec 2026 07:47:29 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327ac1sm6830402f8f.36.2026.12.16.07.47.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:47:28 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Ronald Claveau <linux-kernel-dev@aliel.fr>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Kevin Hilman <khilman@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Jian Hu <jian.hu@amlogic.com>,
	Chuan Liu <chuan.liu@amlogic.com>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-amlogic@lists.infradead.org,
	linux-clk@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH RFC/RFT v2 03/18] clk: meson: vid-pll-div: add set_rate and determine_rate support
Date: Wed, 16 Dec 2026 15:47:27 +0000
Message-ID: <20261216154727.1485022-1-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212-aml_pll_clock-v2-3-e23b60e8a3d8@aliel.fr>
References: <20261212-aml_pll_clock-v2-0-e23b60e8a3d8@aliel.fr> <20261212-aml_pll_clock-v2-3-e23b60e8a3d8@aliel.fr>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_074735_215559_9EAE7CF8 
X-CRM114-Status: GOOD (  11.64  )
X-Spam-Score: -1.0 (-)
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
X-Spam-Status: No, score=-8.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Ronald,

On 12/12/26 21:45, Ronald Claveau wrote:
> Add a `preset` parameter to `struct meson_vid_pll_div_data` and implement
> `determine_rate()` and `set_rate()` callbacks to allow changing the
> divider ratio at runtime. Export the new `meson_vid_pll_div_ops`
> under the `CLK_MESON` namespace.

The T7 needs the same ops for its HDMI video PLL divider, which has the
same val, preset and sel fields as on GXBB. I wrote a similar patch for
my T7 display RFC [1]. I will drop mine and use yours.

Two comments from my version:
- recalc_rate() rounds up (DIV_ROUND_UP_ULL), but determine_rate() and
  meson_vid_pll_div_get_div() round to the closest. As sashiko noted,
  the two can differ by 1 Hz, and then set_rate() finds no exact match
  and returns -EINVAL. Using the same rounding as recalc_rate() in all
  three callbacks avoids it. Mine did that.
- In this version g12a_vid_pll_div still uses meson_vid_pll_div_ro_ops
  (sashiko pointed at it on 13/18). I have a VIM3 (G12B) and can test
  the next version there, and on the T7.

Could you send the clock patches (01-10) as their own non-RFC series?
The T7 clock series would depend on them, and it would not need to wait
for the DRM part.

[1] https://lore.kernel.org/all/20261213100421.907799-1-tanure@linux.com/

Thanks,
Lucas

_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
