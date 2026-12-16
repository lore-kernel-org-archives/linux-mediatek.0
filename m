Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8D04606A334
	for <linux-mediatek@archiver.kernel.org>; Wed, 16 Dec 2026 01:12:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XqPuDuH1;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lMTKZG86
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=vfEw06Ta5d7aAPDu3wfR2oH7I0rBt1TK+LGJnnFn0ew=; b=XqPuDuH1EYYDKZtCGgIR2+kh5R
	Kk7sQQf+Ml0rKLcBo1iuSGMwth8wBemKiwVnV4Dnn8cS0j0hlqp8YSxCysvxjqfBbVJAPTOcU0/yC
	+OGupK2slk48Z/l1UHASFpNTahcad+fuvaWprL8GY1SOywgHh3aBW0Jtel0jtyTf3JEFq/ErDn+z/
	gzHxd3S4IKOgag3XD91hj8+T1xwd9B1KpaTo9uFaHu1mNKDeV84dxvX03xk0jc4KFcvYm4on1k9N0
	+ZMgD8aNzkIWP0rlvcuBZ9NK0Q6QVKvWjUbOkjCk9/BsHK8ZJ5ULPAWTPJNZrPGH9kObzkLakZj5U
	7TfSQeOw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xddZG-0000000C0zu-2jL4;
	Wed, 16 Dec 2026 01:12:30 +0000
Received: from mail-oa1-x2f.google.com ([2001:4860:4864:20::2f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xddZC-0000000C0y0-0afV
	for linux-mediatek@lists.infradead.org;
	Wed, 16 Dec 2026 01:12:28 +0000
Received: by mail-oa1-x2f.google.com with SMTP id 586e51a60fabf-4a76f63b243so1696551fac.0
        for <linux-mediatek@lists.infradead.org>; Tue, 15 Dec 2026 17:12:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797383545; x=1797988345; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=vfEw06Ta5d7aAPDu3wfR2oH7I0rBt1TK+LGJnnFn0ew=;
        b=lMTKZG86+aHpbVPxumy01VEDEBflOVV4HR0TA2R96CaKS8p3kfIvGKjwQIvjVMYodr
         5UYOVWgL0XMGcSfP2l5oep733fxq89ACfCIvfsPZZzZopojyOlRTGCYsxKXBcZX4+dNJ
         4XjUfUKaRUkD4p/f9r0lnglZtDGVey5JZmMSRwUz4X8wkDLWXCAJf1hR5iCHqVtvZPAL
         c0MJp4zyuN+Asjh5OKQo+3JSN7Lukl+VTNhDXo3LHbraokR6uzXok7CzluUM54B0+DYH
         TbeXJURnn7uB/SEl+Xr+6eDalj8Rm/IR+CYFxy3xoxwRAMt3rJZWo4wXJ6yBSRdc0RvJ
         0C7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797383545; x=1797988345;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=vfEw06Ta5d7aAPDu3wfR2oH7I0rBt1TK+LGJnnFn0ew=;
        b=envcmT2G9R8M71IUGNOhmbiSs1LsliY1b7MtHwNkE9buMNgrkuW1K6y+j477ymO6hm
         MSXNLSLh4HRR5jADV9G8JVO2pQ06MafP3kZ4jUc9tALOwpGdJq8koY4QVLJSY/gszRyK
         QbAoj6+AFT3ttyWScbr/lzNmTjbNrBmLnkKft7bgX0Yn/TY7JqTaGA+R/8b7jVuoV7wf
         /d08istd/dMTkaTiJheMLx5ahKq5L6+U2Pw5ome/yNttTUyhegHBIFfti/wu6T5CsVE+
         FrKeEIQKR3k9SQTrU8HRLHy52NuD914LJxzKHMbFQ5jOURBx37YAwXOUIb0UFNbYde19
         NmLw==
X-Forwarded-Encrypted: i=1; AL+hErFH7THbuuvh67d4dwxNpaKrPwiEv+u4r2oeruxAeMagpNvKS6rXS8VRvE2jpw+nghbD3b01NAv2zHoAqKRZXw==@lists.infradead.org
X-Gm-Message-State: AB4q+uHiyWVYoTEJuBO4017qdXxG/X4kjzUOffPpuN4U3OnKSMWcuauK
	Tf0BzUgCfJiHSitCM2N1PkSONulFU6TEc1ffFoscqAKnkdQap6gef/3n
X-Gm-Gg: AZFdTZeyRK4zFqAlHqzPWWCU6O5ZchtSN02s4LKfEnQP0e+T5D0p4q8au1hoAfk2X05
	kN3yujXwzgteF+88kgosx2UYF4IiGqvCUZW4qx0vpWCBkXQ8IhMO+igeP2ri+kaY3Xo/Y6cHCHO
	pUCGhLtm/dGMMuMHsvDkSNOfGsTEfrNfCJItGYFWNZPaE693yOxRt9QR5sRXUy2nloH3/Id9aPm
	M+fgUczI81XNqEVTfdGfMNhJxFWztPocKkNTXI9rKJdEVSuFG5hx6uLqcKjj5OEiGSNzig6bOIT
	Yvu2xlS/rASBPcdyh5DL3Jgd7PsU90nKHRPBoSWTe5TU7OGx+d8e+RM/JdvhnApytvT1HIrvqYP
	9oFTn078JHvrEX/Q2A7gZAVYqQTxL9InArc0SpeD0qAEENuhZW6MqtqyLYylZvDKkqG57nzdtRM
	/aheAHVonmm9GFiz6fXngajtBZb4ElKmAO6abIhqDTfmmfyTaQEsJkq6YNtcZdKYqms5a1Vnc0y
	suTaJMVpa8O9mypG8tULNRh7DVW9P1FRNSUoAnSER8NfvIHna3qrxrtfimsyK8H3ePMVvvC0wlY
	S4c458HSbh6PDkG52G6gv34Q7WMKYK93VnUvnDelHRMANk2Oo2wjQBbZwjgSmOPnRVaje58hVBU
	zKeiVzgElqO1zEH7xuGpFA7dKDUnBR5+lgAKv8uv0FaWEBNqTprg/Jj/JJK8hvoEZ0DA721AamI
	BN5czAweCqjurtJYytgwQpVPn2qDB7p8lUFBpaiTwHjBrUGjfKv64a0JJ6mO7CQbmyIKU50IHkZ
	ZU=
X-Received: by 2002:a05:6820:812:b0:71d:a6cf:9dc9 with SMTP id 006d021491bc7-71fe3d5015emr444671eaf.4.1797383544950;
        Tue, 15 Dec 2026 17:12:24 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506b5d06f1esm3074160fac.2.2026.12.15.17.12.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 17:12:23 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Subject: [PATCH v4 00/20] clk: send abort notifications when a parent
 change is vetoed
Date: Tue, 15 Dec 2026 18:12:11 -0700
Message-Id: <20261215-submit-clk-parent-abort-v1-v4-0-fbef37de800e@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/43OwW7DIAwG4FepOM8dNllGdtp7TDsAcRq2hlTAo
 k5V3r3QHlrtUE3i8mP7038SiaPnJN42JxF58cnPoYTmaSPcaMKOwfclC5LUoiSE9GMnn8Htv+F
 gIocMxs4xw4JgO1JknFZ9j6IAh8iDP17wj89rLtdf7HIV64Y1icFGE9xYvwr6XOHAx1zHo095j
 r+XcgtW5l89ykOgTrWoURMN7n03Gb/funkStcdCN4pQPqQIJLwMxFq22HQN/qXUPaUeUqpQrnT
 XHb4aJ/t7al3XM2Ymz2OLAQAA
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
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, linux-serial@vger.kernel.org, 
 Sebastian Reichel <sre@kernel.org>, Pavel Machek <pavel@ucw.cz>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 Chen-Yu Tsai <wenst@chromium.org>, linux-mediatek@lists.infradead.org, 
 Andi Shyti <andi.shyti@kernel.org>, Wolfram Sang <wsa@kernel.org>, 
 Shubhrajyoti Datta <shubhrajyoti.datta@xilinx.com>, 
 linux-i2c@vger.kernel.org, Heiko Stuebner <heiko@sntech.de>, 
 Doug Anderson <dianders@chromium.org>, Max Schwarz <max.schwarz@online.de>, 
 linux-rockchip@lists.infradead.org, Paul Cercueil <paul@crapouillou.net>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 linux-mips@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 Arnd Bergmann <arnd@arndb.de>, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_171226_196298_3D352780 
X-CRM114-Status: GOOD (  20.79  )
X-Spam-Score: -1.8 (-)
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
Ingenic DRM unlocks its pixel clock mutex only for the change that
acquired it.

The same bookkeeping lets clk_set_rate() unwind preparations when a
clock keeps its old rate or runtime resume skips part of the tree.
Keep notifier chains on each clock so that dispatch visits only the
handles monitoring that clock.

Given the dependencies on the new clock notifier helpers, I suggest
taking the series through the clk tree with acks from the respective
subsystem maintainers.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Changes in v4:
- Serialize Cadence I2C divider updates with clock gating and resume.
  Reject nested changes while a prepared increase is outstanding, even
  if the controller has suspended. Use the resulting rate on POST.
- Pair the Ingenic DRM pixel clock mutex with the change that took it.
- Allocate the first change record alongside the notifier chain under
  the prepare lock.
- Rebase on clk-next.
- Link to v3: https://patch.msgid.link/20261213-submit-clk-parent-abort-v1-v3-0-c1028917ac0d@gmail.com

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
James Hilliard (20):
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
      drm/ingenic: Unlock the pixel clock mutex only after preparation
      notifier: Add an SRCU call for events that cannot be vetoed
      clk: Deliver completion notifications even after a callback error
      clk: send abort notifications when a parent change is vetoed
      clk: Finish pending notifications when a rate change skips POST
      clk: Keep notifier chains on the clock they monitor
      clk: tests: Check notifier rollback on parent and rate changes

 drivers/clk/clk.c                         | 308 ++++++++++++-----
 drivers/clk/clk_test.c                    | 539 ++++++++++++++++++++++++++----
 drivers/clk/mediatek/clk-mux.c            |  23 +-
 drivers/clk/mediatek/clk-mux.h            |   2 +
 drivers/clk/tegra/clk-device.c            |  28 +-
 drivers/clocksource/arm_global_timer.c    |  12 +-
 drivers/clocksource/timer-cadence-ttc.c   |  36 +-
 drivers/gpu/drm/ingenic/ingenic-drm-drv.c |  12 +-
 drivers/hsi/controllers/omap_ssi.h        |   3 +
 drivers/hsi/controllers/omap_ssi_core.c   |  32 +-
 drivers/i2c/busses/i2c-cadence.c          | 101 ++++--
 drivers/i2c/busses/i2c-rk3x.c             |  17 +-
 drivers/memory/tegra/tegra20-emc.c        |  21 +-
 drivers/memory/tegra/tegra30-emc.c        |  20 +-
 drivers/soc/tegra/pmc.c                   |  14 +-
 drivers/tty/serial/xilinx_uartps.c        |  16 +
 include/linux/clk.h                       |  81 ++++-
 include/linux/notifier.h                  |   2 +
 kernel/notifier.c                         |  38 ++-
 19 files changed, 1035 insertions(+), 270 deletions(-)
---
base-commit: b8fd42bc9aa0277d658e13ec485df7eabf04772e
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/clk/linux.git clk-next
change-id: 20261021-submit-clk-parent-abort-v1-b9232ac83dd1

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>


