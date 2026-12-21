Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C4B960DBC48
	for <linux-amlogic@archiver.kernel.org>; Mon, 21 Dec 2026 17:50:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rHizIyZE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=5j9yhui5W1nQ/NSzk1Tst7c93mSzTLLVFc58AgF3IAE=; b=rHizIyZEnP+3c6whwbhWwwggOg
	HWVGmqRhe9LOeEZRZkFqUDMe8o4o+6OkTpg1b0KfXORanRGXQMe6LJIKMnMdQoBkknBeo9aLUcNWj
	QSJ/ciMuwVgszLct4VEd+i1H6qY6UlNSJwWNXQUTZL7dhxLjw2QQv9430OHwPgXvMVJWLbQsgB3tD
	0OgP1rRYu0IgYad7OEx2wRdmGmMPikfSx/yaA7aNh0ATrHbY07IAGys5nQGZ4GU50+HkalXXQ1+5S
	cndPoaRI10MTSMawhKdFj9NqI2aenzdFaQy9O3VWyZQrnbcd+QspzQBxd/BtiNPf1Y/2rP2NdAudj
	1DMs9EzQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfhWv-00000008qm5-0GcU;
	Mon, 21 Dec 2026 17:50:37 +0000
Received: from mail-wm1-f49.google.com ([209.85.128.49])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfhWV-00000008qMk-3fIG
	for linux-amlogic@lists.infradead.org;
	Mon, 21 Dec 2026 17:50:20 +0000
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bd8159a322so268815e9.1
        for <linux-amlogic@lists.infradead.org>; Mon, 21 Dec 2026 09:50:11 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797875410; x=1798480210;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/uK+6a8ruuEC5i1l2ebV4iMMfYnYd9mFS4OhW59vhzU=;
        b=NOqSlA1h+mZV5JpfcttRBEukzyOVez3OwxaZqZwVVV0yVhj7eV9k9gmgwyL6iRzb74
         iVwZoM+8wlj6hGUkMRqpbbI+suOLqgSbKYeVUxD8ZdDRHMr/bgcZCi6IStGcfBlXEg4T
         aLY/mKthcW1xtMD2ynpbOIlUOLOyoaOErmEjhrjuYsWA/YEYbMh0EdbE1w2qqnnvywLP
         5MsMZLNN62AkNPDScMZt7+hJzR8h6m5PQB6LOfIOMEdLOdCXwUAjTFxHJa1KKmI4ZMX+
         5hmIfIDRuz8KBTXccxQDUwUoic8otQ/OjaujBfvGaFaaSJ+uvwhtXeveAvL/qZdbwYZy
         pULw==
X-Forwarded-Encrypted: i=1; AL+hErG/o1hWj6k6dPpn+zt0ABimcqU6NovieClapv3sj7hZmtnuUeXf7AmyrbJPWZRo/1xcBEFuxHp4xBSSZro/@lists.infradead.org
X-Gm-Message-State: AB4q+uEb6pgZuQXolpJ/RZjilCusBf0PdnasqszXyaa0DDEjHIX/AQx6
	rikjOJimT/0xyPDQRZ4KqQHQoulJPxQqZ0sudenQ83NLI8+UkjK1PVo0
X-Gm-Gg: AZFdTZdeW3tkhevjJTN7NGlU3+4nvOnoz++AjHXe67iRqUj99E1r2GrF7gY7cb4tdAc
	mwOaKN5UQg3qpq+QTdqHaLgvacLF2jMjEyfFGh0qE5jabzXvfkYG1ObkbNQ3kIjrTqFgAOklolz
	cCVG177eygx3fWTCMHC6YIwnMnPiepmq+/aKpsAzKzH9C6fOKh2/7C9pKbFJoo4ZltYVYjLCl4K
	X/LNZuWOmjRspQBM1eQABtJUa7xMcsJdgzXandbDXK/WTizWeUQm3Lbrz0rD9oJWG8bwHujJAXz
	XsHpEKaAsdzTLpJhTRgMY/nC4T2ENr67Yt/3kpXJ5ES2cmaofcR6qrrqOS3xTSWBld977SFZvD6
	XDHmk4NYNbv5K8ExtXqaVvPNvUlnt18FuUj5aeEStYfo2b478RI63wWiDgh/oRk69RWJ3hTjlzG
	IAfWmR3GlLs/CONjqYTdteBSmPicqnnhU9J9F58+ZB+w1E8M6kTbqlsG3zZDznDs7ahyvRfBZGK
	1peP9O/jZ4o/KHmHy8WNZYDaOvf7t81rbBXanVqYP/HGjsTlktzqYh0MGLWXCxaXDm1oB2lP6+m
	Pz3g5uo1eGpJVS2iZMNmY8bKdlBH4x/d36aC0X6NKIJdheQbRWx5uxzqBbnyglb9dTWzEjnG/uQ
	fHj54GKi9SYkDFyfPen6R6uYHYHcZbvsI5kSAAF48B0kgdw==
X-Received: by 2002:a05:600d:82d1:b0:4bd:8aea:160d with SMTP id 5b1f17b1804b1-4bdb24ece4cmr139962265e9.4.1797875409759;
        Mon, 21 Dec 2026 09:50:09 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdc3a3fc58sm72973945e9.13.2026.12.21.09.50.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 09:50:09 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Vinod Koul <vkoul@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Mathias Nyman <mathias.nyman@intel.com>,
	Jerome Brunet <jbrunet@baylibre.com>
Cc: Kevin Hilman <khilman@baylibre.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 00/10] Add USB support for the Amlogic T7
Date: Mon, 21 Dec 2026 17:50:07 +0000
Message-ID: <20261221175007.478937-1-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-266737@kernel.org>
References: <20261213112510.961141-1-tanure@linux.com> <sashiko-outbox-266737@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_095012_021177_56777827 
X-CRM114-Status: GOOD (  16.53  )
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
X-Spam-Status: No, score=-8.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi all,

On 13/12/26 11:43, sashiko-bot@kernel.org wrote:
> Sashiko has finished reviewing this 10-patch series:

I checked the 8 comments on a Khadas VIM4, with v3 on next-20261215. I do
not plan a v4 for them.

Patches 4 and 5, the controller restarts before the USB 2 PHY on resume:
the order is as described, but it works on the board. In a suspend test
with pm_test=platform the USB power domain was switched off, and the
devices on the USB 2, USB 3 and USB-C ports came back. With runtime PM
the domain was switched off too, and the on-board USB 2 hub was found
again. I did not test system suspend with wakeup enabled.

Patch 10, CLKID_SYS_PCIE_PHY: I restarted usb0 with this gate off. The
USB 3 PHY init passes, and it returns an error if the PHY control
registers do not answer. The port state is the same as with the gate on.
No USB 3 device was connected in this test.

Patch 2, exit and timeout paths: the next init holds the PHY in reset and
sets the port registers again, so it does not depend on the old state.
Unbind and bind of usb0 works.

Patches 4 and 6, dr_mode: only the host role is supported, and the VIM4 is
the only board that enables these controllers. This can change when device
mode is added.

Patch 9, missing Fixes tag: this one is right. The commit is 140f074c3127
("clk: meson: t7: add support for the T7 SoC PLL clock"). I will add the
tag if there is a v4, or it can be added when the patch is applied.

Patch 9 is new in v3 and has no review yet. Jerome, could you take a look?

Thanks,
Lucas

_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
