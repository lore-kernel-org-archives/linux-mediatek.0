Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 872AE606A6AD
	for <linux-mediatek@archiver.kernel.org>; Mon, 14 Dec 2026 02:17:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YE74raHN;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h6Y9g9rf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=8Br6dCvTE+g+dVBtZR3wMNDZ5ItidQxO/dsooquIkBE=; b=YE74raHNGO/2s9WYSbOPKuaW8/
	9DliF5csVjTSaaU6NbSO4CZv+8elTiWt776czEVpV8OWdZYttVbY/oc58kluGUTCTlxtMdyWNQLu/
	6Ht97VOKnB2TGpQg/bo4/Ckvqmthz6y/l5Zgcw6nMwiUDeXKOOV3q+4I4g7QStFF1FXYu0kUrUPm/
	l30TKEpRNCB6rRHnFb1w6HrnV32HQkE+iqW7x3NwvZnUxc5LBAMKoLwjXDMxc2dqRkaIf5gTl2T/u
	MFhn+OttT7GO0QL/iqN876IXCBOm6SocBQYfgelUsixAe7feDWMS5M+ha6ikPxS70Si9gw+RQV6RI
	krnC2jTw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcvd6-000000060iE-1C7V;
	Mon, 14 Dec 2026 02:17:32 +0000
Received: from mail-oa1-x35.google.com ([2001:4860:4864:20::35])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcvd2-000000060gI-0O8U
	for linux-mediatek@lists.infradead.org;
	Mon, 14 Dec 2026 02:17:31 +0000
Received: by mail-oa1-x35.google.com with SMTP id 586e51a60fabf-451a49abd8aso2388507fac.3
        for <linux-mediatek@lists.infradead.org>; Sun, 13 Dec 2026 18:17:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797214646; x=1797819446; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=8Br6dCvTE+g+dVBtZR3wMNDZ5ItidQxO/dsooquIkBE=;
        b=h6Y9g9rfw4IOSlmKCPYVTv+WZSJ81q5R79NxhYqJDsDeejVc5/ITXb4qPcqcQN4WTI
         Z9FFr6fieX7at8YpdDLryeg4MlPrHy0AYFuped79/0AZyhkLe9zHsb1/LjTNuWHJZCsG
         V8mCg2sQsq2ySZY9/M670XIWxoGglK50/Wkp4kZo15Hk3kXd7PDpzG0sAEtE/ReXjmv7
         BP5Scp+cOzKYttXo3zdF5gcMamgQIe8v0ER+OGFWxMcsyci8UaRm6w13m7LqQfCIpnvu
         S8Nlq/52Tyjl7GCu3W2TuYaj5j0HWVhi8Z0Me1wi/ZhFp3dEiEVjkxtPQ34rIr7nOh+4
         BrAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797214646; x=1797819446;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=8Br6dCvTE+g+dVBtZR3wMNDZ5ItidQxO/dsooquIkBE=;
        b=lPx2ufwWi6IQXSVquQSvnmOeQvO5o90JWRPOWhAEVezPuqFBPLH2y6n1DWw7sMWTz+
         zFEWfJSw56PTuqFTf/bWV6begXZP659+sgS+643LNivZvP72IwMxEOg5dc2oprmmvV+j
         qd3VHkgwyX8YuDF9dDocjqnkzFNUyNPE2DIDTntNq9IADQaLdARAxIdHzd0Jmp4Ps8by
         p77u8qsY9FYyM7wxyPRfrb1mlkMDRFYtKYv7zjF32oVLilOnwrMty40p3RikpYuuaP9N
         tiMYZJDcc9XsweUcqGCaQnoKse10nUrnSOWSZoZL+brkWCHAIFioM5EI/uG+B40C1ERN
         4zsg==
X-Forwarded-Encrypted: i=1; AL+hErFGtFsL4o70Y8wmQH4/ggE5I5Ns5BfljKFyw3oOeKYp7qv27cq03TI3lYHbiqnQWuJPlHz1lBUvB0UR0049rQ==@lists.infradead.org
X-Gm-Message-State: APuU4Z9Hw8PQbpjIN+gXiBL0BzX93JTHQW7uMmoYEGQjLt5KKTt//0MU
	7vLXBc1puDLdSDy9jdUFZxbFbv+PIBIn1jpHGsN61qutH2x309RfFibk
X-Gm-Gg: AZFdTZed/KAxkOwJKNYIniv3i28iV70VaLXtOku4Jwb8NYjhRqr2PWxUVXN0KF6ILVT
	m/hVgA/plyWOXdh5b6H0gk/acO/3bswSM1hcn6RyWfkQg79OehN6S90r9TgoKcYG3JiN88Q1S1m
	75VAf6OypXVw9RvmnHMWL3vbyfPl0Kc2xwH2Kv6YqmRHgOpd9gH/FLd8Uahx5PZ4Gknbkaobyar
	91Vc4FG19NIELDmkiXX2IoGtQr7Wi4PICa18xkm9aLhH6iLwEvj2aj9oJWOASb34X3ZMXhM0c/z
	JcZLPyrsooFn3Ll6VuQUBdZFRTQAgI0FvkilYdXzgplZLM4R/SrvsM7Dqrgq/8cdkSVDgG4P/oo
	FZoZWRtRCZnZhT8h9oRkvut60JPGc8tnwRiCmeZs0wyD1B2jkaFvfb9hrxXulTrlqSsLOtL4Bz6
	L6bAMu/8ug7awTSSB9Tz9mVLP+WeCB3s6qIOQ7WsY+Xvdetp61NOyhBmvDmyqqkSApyZ13dh0vA
	hiYsjb8/fQ7gSfK2bY0pQ1vsTaSyRJ613LJqq0Web1jJ2t6BQVK3velF/IYcGVtcD5lZDyt9y20
	IjNhFAkarcnqSWwpTY2RIp56o8sL1pF86sf+hv9aJIpeKq17KalytFMv83VBgIi6bSe0vj+7hsu
	+faENdn9mL3Mzicm4noBwnldYMdyloPqcKyCcjRM0ibzmDV4xIL3qPoAAO4G0uZsw+nwJvEIFq1
	sB2TGw5W9wWVXmeaHWmrWWLF5CkwopK15W9UkDG8Niy/XEzXLixbF0jCmfSSkpobi/HkkWEGax6
	xI=
X-Received: by 2002:a05:6870:c0e:b0:4ad:6c6d:ce63 with SMTP id 586e51a60fabf-4fef2f62153mr5050780fac.31.1797214646423;
        Sun, 13 Dec 2026 18:17:26 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4ff5acca8c2sm3954068fac.9.2026.12.13.18.17.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 18:17:26 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Subject: [PATCH v3 00/19] clk: send abort notifications when a parent
 change is vetoed
Date: Sun, 13 Dec 2026 19:16:59 -0700
Message-Id: <20261213-submit-clk-parent-abort-v1-v3-0-c1028917ac0d@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/43OwQ7CIAwG4FcxnK3STpfNk+9hPADrHOqYAVw0Z
 u8u6EFPxoTLT9sv/0ME9paD2MwewvNogx1cCsV8Jkyn3IHBNikLklSiJIRw1b2NYM4nuCjPLoL
 Sg48wIuiaClKmKpoGRQIunlt7e+G7/Tun6yObmMW8oVVg0F450+WvhC4z7PgW87izIQ7+/io3Y
 mb+6pEeAtVFiRVWRK3ZHnplzwsz9CL3GOlDEcqfFIGEdUtcyRJX9Qq/qWmanlwo1UVAAQAA
X-Change-ID: 20261021-submit-clk-parent-abort-v1-b9232ac83dd1
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Prashant Gaikwad <pgaikwad@nvidia.com>, 
 Thierry Reding <thierry.reding@kernel.org>, 
 Jonathan Hunter <jonathanh@nvidia.com>, Ulf Hansson <ulfh@kernel.org>, 
 Dmitry Osipenko <digetx@gmail.com>, linux-tegra@vger.kernel.org, 
 Krzysztof Kozlowski <krzk@kernel.org>, Russell King <linux@armlinux.org.uk>, 
 Thomas Gleixner <tglx@kernel.org>, 
 Patrice Chotard <patrice.chotard@foss.st.com>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Andrea Merello <andrea.merello@gmail.com>, 
 linux-arm-kernel@lists.infradead.org, Michal Simek <michal.simek@amd.com>, 
 Soren Brinkmann <soren.brinkmann@xilinx.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, linux-serial@vger.kernel.org, 
 Sebastian Reichel <sre@kernel.org>, Pavel Machek <pavel@ucw.cz>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 Chen-Yu Tsai <wenst@chromium.org>, Miles Chen <miles.chen@mediatek.com>, 
 linux-mediatek@lists.infradead.org, Andi Shyti <andi.shyti@kernel.org>, 
 Wolfram Sang <wsa@kernel.org>, 
 Shubhrajyoti Datta <shubhrajyoti.datta@xilinx.com>, 
 linux-i2c@vger.kernel.org, Peter De Schrijver <pdeschrijver@nvidia.com>, 
 Heiko Stuebner <heiko@sntech.de>, Doug Anderson <dianders@chromium.org>, 
 Max Schwarz <max.schwarz@online.de>, linux-rockchip@lists.infradead.org, 
 Arnd Bergmann <arnd@arndb.de>, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_181728_155843_FF62F71E 
X-CRM114-Status: GOOD (  19.37  )
X-Spam-Score: -1.9 (-)
X-BeenThere: linux-mediatek@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-mediatek.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-mediatek/>
List-Post: <mailto:linux-mediatek@lists.infradead.org>
List-Help: <mailto:linux-mediatek-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-mediatek>,
 <mailto:linux-mediatek-request@lists.infradead.org?subject=subscribe>
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-21.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When a driver vetoes clk_set_parent(), the mux keeps its old parent,
but drivers that prepared for the switch never get an abort. A timer
can keep a divider chosen for a rate increase that did not happen.
On a veto, clk_set_parent() now notifies those drivers and returns
-EBUSY without asking the provider to switch parents.

The clock core still stops PRE at the first veto. It sends ABORT only
to the clocks PRE reached, using the same old and proposed rates. On
the vetoing clock, ABORT restarts at the head of the notifier chain,
so a callback can receive ABORT without having received PRE. Only
PRE can be vetoed. A new SRCU helper lets POST and ABORT reach the
rest of the chain even if one callback returns an error.

A notifier can also trigger a nested change with the same rates. A new
helper lets drivers match a completion to the PRE that changed their
hardware. Cadence and Rockchip I2C can then avoid rewriting registers
if they never changed the dividers. OMAP SSI resumes only the ports it
quiesced and keeps the TX divisors for the unchanged rate. Tegra20
EMC restores timings only if it programmed its shadow registers.

The same bookkeeping lets clk_set_rate() unwind preparations when a
clock keeps its old rate or runtime resume skips part of the tree.
Keep notifier chains on each clock so that dispatch visits only the
handles monitoring that clock.

Given the dependencies on the new clock notifier helpers, I suggest
taking the series through the clk tree with acks from the respective
subsystem maintainers.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Changes in v3:
- Keep clk_set_parent()'s existing stop at the first veto. Record the
  clocks reached by PRE and replay their saved rate pairs on ABORT,
  including across nested parent changes.
- Match driver cleanup to the change that prepared the hardware. Let
  peer callbacks unwind if a Tegra power-domain update fails.
- Keep the Tegra30 EMC usable when either timing check rejects a rate.
  Restore Cadence and Rockchip I2C dividers only after a prepared
  clock increase.
- Pair Tegra20 EMC timing updates with successful preparations.
- Let POST and ABORT reach all subscribers despite callback errors.
- Abort outstanding preparations if clk_set_rate() skips POST. Keep
  notifier chains on the clock they monitor.
- Clarify how a veto affects later notifiers on the same clock and which
  rates are reported on success.
- Use KUnit-managed lifetimes throughout the mux notifier fixture and
  cover child POST suppression, a temporary divider, nested changes,
  multiple handles, completion errors and a retry after an unchanged
  rate.
- Rebase on clk-next.
- Link to v2: https://patch.msgid.link/20261210-submit-clk-parent-abort-v1-v2-0-5f2e80614941@gmail.com

Changes in v2:
- Notify the whole subtree with PRE_RATE_CHANGE before checking for a
  veto, then send ABORT_RATE_CHANGE to the same subtree with the same
  rates, as clk_set_rate() does. v1 sent ABORT_RATE_CHANGE through
  __clk_recalc_rates(), which also reached notifiers that never saw
  PRE_RATE_CHANGE, reported the current rate as both the old and new
  rate, and overwrote req_rate (Brian)
- Move the tests to their own patch, use clk_hw_get_clk_kunit() and
  check the rates in the notifications (Brian)
- Add a test for a notifier on a child of the mux
- Drop Konrad's Acked-by since the fix has changed
- Rebase on clk-next
- Link to v1: https://patch.msgid.link/20261021-submit-clk-parent-abort-v1-v1-1-2936181822fc@gmail.com

---
James Hilliard (19):
      clk: tegra: do not stop clock change completion notifications
      memory: tegra: Leave the Tegra30 EMC state unchanged on clock abort
      clk: let notifiers match completion to their preparation
      soc/tegra: pmc: unlock only for a prepared PCLK change
      clocksource/drivers/arm_global_timer: Restore only a prepared prescaler
      clocksource/drivers/cadence-ttc: Pair prescaler writes with their clock change
      serial: xilinx_uartps: Do not reset FIFOs after an unprepared clock change
      clk: tegra: Restore the power domain only after a prepared increase
      HSI: omap-ssi: Resume only ports quiesced for a clock change
      clk: mediatek: Restore the bypassed mux parent only for its clock change
      i2c: cadence: Restore dividers only for a prepared clock increase
      memory: tegra: Restore Tegra20 EMC timings only after preparation
      i2c: rk3x: Restore dividers only for a prepared clock increase
      notifier: Add an SRCU call for events that cannot be vetoed
      clk: Deliver completion notifications even after a callback error
      clk: send abort notifications when a parent change is vetoed
      clk: Finish pending notifications when a rate change skips POST
      clk: Keep notifier chains on the clock they monitor
      clk: tests: Check notifier rollback on parent and rate changes

 drivers/clk/clk.c                       | 322 ++++++++++++++-----
 drivers/clk/clk_test.c                  | 539 ++++++++++++++++++++++++++++----
 drivers/clk/mediatek/clk-mux.c          |  23 +-
 drivers/clk/mediatek/clk-mux.h          |   2 +
 drivers/clk/tegra/clk-device.c          |  28 +-
 drivers/clocksource/arm_global_timer.c  |  12 +-
 drivers/clocksource/timer-cadence-ttc.c |  36 +--
 drivers/hsi/controllers/omap_ssi.h      |   3 +
 drivers/hsi/controllers/omap_ssi_core.c |  32 +-
 drivers/i2c/busses/i2c-cadence.c        |  38 ++-
 drivers/i2c/busses/i2c-rk3x.c           |  17 +-
 drivers/memory/tegra/tegra20-emc.c      |  21 +-
 drivers/memory/tegra/tegra30-emc.c      |  20 +-
 drivers/soc/tegra/pmc.c                 |  14 +-
 drivers/tty/serial/xilinx_uartps.c      |  16 +
 include/linux/clk.h                     |  81 ++++-
 include/linux/notifier.h                |   2 +
 kernel/notifier.c                       |  38 ++-
 18 files changed, 999 insertions(+), 245 deletions(-)
---
base-commit: c36cf83b2e77757f40d2d15a37f93629c0c61971
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/clk/linux.git clk-next
change-id: 20261021-submit-clk-parent-abort-v1-b9232ac83dd1

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>


