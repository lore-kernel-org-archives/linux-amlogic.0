Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 049B7606A31A
	for <linux-amlogic@archiver.kernel.org>; Thu, 24 Dec 2026 09:29:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=w+WcbtOY;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bm/MtvyD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Z2YaTqz7vdtfwS5nmu5h01pvfq0aCx0aApd9pFnMc0s=; b=w+WcbtOYOgNyXEptqFeptqSsNK
	RtlUDMnhEUs8HJtFSWxmutKuk6n2wkVHTCbCLvelpjlT4DLmX4ITJt4PnJqt7Pem7WHvE29VrcZKW
	M+kbEzYXpyulN4GykRAF8qOd7a9OEqfbYTFaxn6dKfrDgOiPpkRqpXXKDzo8WyXhMVK6/pPTv3312
	z642bHWoMd5DMbwy0GEXTfauflyAbHUSM9U8/f6yZocKCqOqfxhv22nJJ9gVIeILrXf639uU8U78H
	rwpwvjCyYEMwxwqzRbWAEgIENyMvlJrYT6e3QZtKenv1Ajj7+EH3Cry3bRKS6MlRUD6z8w4RzOAcF
	eHDDj9MQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgf8F-0000000Emxx-3vWe;
	Thu, 24 Dec 2026 09:29:07 +0000
Received: from mail-qv1-xf2c.google.com ([2607:f8b0:4864:20::f2c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgf8C-0000000Emwg-2vND
	for linux-amlogic@lists.infradead.org;
	Thu, 24 Dec 2026 09:29:06 +0000
Received: by mail-qv1-xf2c.google.com with SMTP id 6a1803df08f44-9248de3c318so2597546d6.1
        for <linux-amlogic@lists.infradead.org>; Thu, 24 Dec 2026 01:29:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798104543; cv=none;
        d=google.com; s=arc-20260327;
        b=TOR/LZUQSQqiC07mGx44aovcUK8+fpmrytvoiw9+uWWeV5VQTvyYSqno0ZknBOsm0a
         IfOCco1PcGDz1/D88DcRaISC2+0WTsX8cL2nOZ5lKFxXhS2x0u+TjZp+l4Cbr8Qx91O7
         LL6cBjs3ayglHAhngQlDhfs8JpRAGViZW3CLxuFTWHZkWOw++qFzVqr/69+QbTE3Rw5q
         1DDYea6HJoE2mGJabs2JEICScd/FCLZ/276ez6UFaFiW3/deyeQGUDku3WkngbiVstp4
         vG8618YEt/FGi7/bcnAmHjDjcDwMY80w9J4czAYY0KI9qrSX3Lrnz4M7JHhZsuwKg9pp
         lR2w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=e1lz6ofIWDv54dthcO3WP9r1+sGSIgNjGTxCG0m+hqM=;
        fh=3otOzNo8IPu3nXxaU4s1POPpxm6wkZ/gtsVwpOZGyGA=;
        b=UGMH/H8iYUEzwwH50TyP0sxxaGhz2WJkIlYUqH9RKi9pJAlXGNJ2MmljOuFzQRGWpR
         WIrbJG7YUHyZGk9MM+ha+jQlpz5D8W77i6b40xzExkYGkafRGzw0loQ3/ys0w1Om60ZF
         1XE17gRV7xBOa4/yr8Cch+APWfmpGiRY5/+2QkyM3yBcnD4b4Uk1YBj3H+56lqaZMDIm
         XHj+1x12LPNxUFQKyFXZNA0XmormcZ3d1phIXdQSlwAnqTJ3VcZiQDw/3rc+ZCf15b5y
         KFOu/veCvRYsTQYDZc236mIELdlUeYv+V00dT8h/HveLq4JC9XZYIov8r0zPXiYucwtD
         FNHg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798104543; x=1798709343; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e1lz6ofIWDv54dthcO3WP9r1+sGSIgNjGTxCG0m+hqM=;
        b=bm/MtvyDTdT2uTdI+DK74GkQFxLvH4k38u8epSKIggtlpUQ/WakLJtcwu5+fbHWUTI
         BEax53rLX7jDCNUMq2Kd3BABi46DrnxLTQrVS9coblBdEHHF2zsZUIOSR4H3EtDMvJvt
         WB73/j/G/H2YY7vhRGkz6J+zkqtuGYRup8/BIR2xQq9kF0GO+uRNj76xmKA4j4LuQ6q2
         E7LlHLfpiRe6rk1GuwNnQgMYff+mtmLa06vFUFhgib0vpoZtxXIUqaNNA4nTEb63g2fk
         LKAx2/BWDhMk5+jlusDH8qG5e42U6nQ9YLqFLFGNmg8veaqZdh7yNlol+OuvBil4I2tF
         DG+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798104543; x=1798709343;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=e1lz6ofIWDv54dthcO3WP9r1+sGSIgNjGTxCG0m+hqM=;
        b=UR8G6LNGx1XfeFMj8nnh5dVtRhHX5RzgM+0sTsMQaCm4yro+NYq8fQbCdwSJKBkZhy
         RIZwRle3u9XhBwstseyKHaV3yJScLB0/PkbUuQHAaLXiYVgJZnptK9dEPNryiLKeSbla
         r10kq8eW+6JA0S1moSE8Z/aStLz/XHJ+WOUFu/S9qQDA7L071PHVUkoIVj4VBZ+vIX05
         X3ZUae2l+UA53016uzacUQcWgnWeBec+h/RMj72JIcecQsE75QbkVcBraHR+vQfbvoBJ
         651K9yEbA27Z+zJyqhaGUVLl3c8LADzvXoWGzpfwJukQT9e/kutcpquGLZdh0yeQU2Sv
         Giqg==
X-Forwarded-Encrypted: i=1; AL+hErHA7J8LiY4p1v3Zec9F0xYmV5bvJJRtQI+gwfhtnrZUTPOZSTHSNuURT0UU/sfCIcVFBQM80R2t+R2o2Eo6@lists.infradead.org
X-Gm-Message-State: AB4q+uGwM+6RI74fXiOv6F/UGlW52OY47fhUOQRR8KqbfAhlBxfF5kNy
	aeyEa0I4NTHECbq9EjE6UtKG661FAm6QPbE8z1hsp6VYjKroSrBghDbN6T1ugFuHTwHMuuAIS8k
	Ke3ZsWKk4m4wOKovZQkwlzVQV9HG5HWI=
X-Gm-Gg: AZFdTZet7CzAbY6d2Tr/emGMojpn8rTB5JnTcO6RyBTbJHXPjx37oXBNdMDL9xNpC9S
	zJgbIHgsJo6KRsbDcUpWI2b86fyXnm80SyxKdCvzMXUCwmc0bu9PTWZvCMn++aYbFfwHOicrzal
	kX9yf3Q/u2BdIYkf0LnhBw7qpsR7MqO2ldDeH6iFJ0cNLm9rbJwgHAzaePNDe5yaEdH57NEA36D
	FBaHrEVbGGqNg6foZ+TLCQ7x9n/ZTikUdfZamVUgJxEN58UGyF8w+KL+4T15/wQ7kKTGKVaxpiX
	e/f/OsztH3rBfNJslOiKhAok0DQHLvCC0l0GmF5e1VVXBDjNM09kptaLR0XLH0DsqMOdkw0N4B0
	WVQxpsXXgFzuB6ubOJRn07oKZ8lmJSwNv6AHnMQnipJw+PpYbIey0hFxxiw==
X-Received: by 2002:a05:6214:1313:b0:924:8a27:beb4 with SMTP id
 6a1803df08f44-9249fce3551mr202206246d6.5.1798104543125; Thu, 24 Dec 2026
 01:29:03 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261222-sc2-pinctrl-v2-0-1c5966113162@gmail.com>
 <20261222-sc2-pinctrl-v2-1-1c5966113162@gmail.com> <20261223-bazooka-mantra-61d57d5ce88e@spud>
In-Reply-To: <20261223-bazooka-mantra-61d57d5ce88e@spud>
From: Mayank Raut <msingh2127@gmail.com>
Date: Thu, 24 Dec 2026 14:58:52 +0530
X-Gm-Features: Aa3M54ou7DlafUeafgGzQsrYouYsL7xyd6-R1U0Yx_5ILqjiVD6qgBfJ48SqKKM
Message-ID: <CAEsGsFnOomk53qAh4h+Y7oBvnjXay-5hBZt3mmcQbpV6t3uVLg@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] dt-bindings: pinctrl: amlogic: Add SC2 peripherals
 pin controller
To: Conor Dooley <conor@kernel.org>
Cc: Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Kevin Hilman <khilman@baylibre.com>, 
	Jerome Brunet <jbrunet@baylibre.com>, 
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>, Bartosz Golaszewski <brgl@kernel.org>, 
	linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
	linux-kernel@vger.kernel.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_012904_738567_312FE811 
X-CRM114-Status: UNSURE (   9.35  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-1.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 23, 2026 at 11:10:07PM +0000, Conor Dooley wrote:
> On Tue, Dec 22, 2026 at 09:08:20AM +0000, Mayank Raut via B4 Relay wrote:
> > +#define GPIO_TEST_N 86
>
> Is this an actual pin?

Yes. TEST_N is a real pad on SC2. It is the last pin of the peripherals
pin controller and a one-pin bank of its own (pin 86), with its own mux
field (bits 3:0 of PERIPHS_PIN_MUX_F) and its own GPIO, pull and
drive-strength registers. Patch 2/2 registers it as the TEST_N bank, so
it can be used as a normal GPIO. The A4, A5 and S7 bindings describe
the same pad as a one-pin bank too.

Mayank

_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
